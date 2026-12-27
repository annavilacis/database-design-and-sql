drop function if exists round_number;
delimiter $$
create function round_number(num float)
returns float
deterministic
begin
    return round(num,2);
end $$ 
delimiter ;

DROP PROCEDURE IF EXISTS req08_populate_exchange_rates;
DELIMITER $$

CREATE PROCEDURE req08_populate_exchange_rates(IN ngroup INT)
BEGIN
    DECLARE v_schema VARCHAR(128);
    DECLARE v_today DATE;
    DECLARE v_next_day DATE;
    DECLARE done INT DEFAULT 0;
    DECLARE v_currency VARCHAR(10);
    DECLARE v_last_date DATE;
    DECLARE v_last_rate DECIMAL(18,6);
    DECLARE v_insert_day DATE;
    DECLARE v_random_rate DECIMAL(18,6);

    DECLARE cur_currencies CURSOR FOR SELECT currency_code FROM tmp_currencies;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    SET v_schema = CONCAT('G', ngroup, '_challange2_music_festival');
    SET v_today = CURRENT_DATE();
    SET v_next_day = DATE_ADD(v_today, INTERVAL 1 DAY);

    CREATE TEMPORARY TABLE IF NOT EXISTS tmp_currencies (currency_code VARCHAR(10) PRIMARY KEY);
    TRUNCATE TABLE tmp_currencies;
    SET @aux = CONCAT(
        'INSERT INTO tmp_currencies(currency_code) ',
        'SELECT DISTINCT currency_code FROM ', v_schema, '.ExchangeRate'
    );
    PREPARE st FROM @aux;
    EXECUTE st;
    DEALLOCATE PREPARE st;
    OPEN cur_currencies;
    currencies_loop: LOOP
    FETCH cur_currencies INTO v_currency;
    IF done = 1 THEN LEAVE currencies_loop; END IF;
    SET @aux_last = CONCAT(
        'SELECT MAX(`date`), MAX(`rate`) INTO @last_date, @last_rate ',
        'FROM ', v_schema, '.ExchangeRate WHERE currency_code = ''', v_currency, ''''
    );
    PREPARE st_last FROM @aux_last;
    EXECUTE st_last;
    DEALLOCATE PREPARE st_last;

    SET v_last_date = IFNULL(@last_date, v_today);
    SET v_last_rate = IFNULL(@last_rate, 0);

    SET v_insert_day = DATE_ADD(v_last_date, INTERVAL 1 DAY);

    WHILE v_insert_day <= v_next_day DO
    IF v_last_rate = 0 THEN
        SET v_random_rate = 0;
    ELSE
        SET @aux_pick = CONCAT(
            'SELECT rate INTO @pick FROM (',
            ' SELECT rate FROM ', v_schema, '.ExchangeRate ',
            ' WHERE currency_code = ''', v_currency, ''' AND rate > 0 ',
            ' ORDER BY `date` DESC LIMIT 30',
            ') t ORDER BY RAND() LIMIT 1'
        );
        PREPARE st_pick FROM @aux_pick;
        EXECUTE st_pick;
        DEALLOCATE PREPARE st_pick;

        SET v_random_rate = IFNULL(@pick, v_last_rate);
    END IF;

    SET v_random_rate = ROUND(v_random_rate, 2);

    SET @aux_ins = CONCAT(
        'INSERT IGNORE INTO ', v_schema, '.ExchangeRate(`date`, currency_code, rate) ',
        'VALUES(''', v_insert_day, ''', ''', v_currency, ''', ', v_random_rate, ')'
    );
    PREPARE st_ins FROM @aux_ins;
    EXECUTE st_ins;
    DEALLOCATE PREPARE st_ins;

    SET v_insert_day = DATE_ADD(v_insert_day, INTERVAL 1 DAY);
    END WHILE;

    END LOOP;

    CLOSE cur_currencies;
    DROP TEMPORARY TABLE tmp_currencies;

END$$

DELIMITER ;


DROP EVENT IF EXISTS req08_populate_rates_group_51;

CREATE EVENT req08_populate_rates_group_51
ON SCHEDULE EVERY 1 DAY
STARTS TIMESTAMP(CONCAT(CURDATE(), ' 22:51:00'))
ENDS TIMESTAMP(CONCAT(YEAR(CURDATE()), '-12-31 23:59:59'))
DO CALL req08_populate_exchange_rates(51);


#CALL req08_populate_exchange_rates(51);
