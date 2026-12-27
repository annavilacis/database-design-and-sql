DROP FUNCTION IF EXISTS req06_currency_exists;
DELIMITER $$

CREATE FUNCTION req06_currency_exists(p_currency_code VARCHAR(10))
RETURNS BOOLEAN
DETERMINISTIC
BEGIN
DECLARE v_code VARCHAR(10);
SET v_code = UPPER(p_currency_code);
IF EXISTS (
    SELECT 1
    FROM ExchangeRate
    WHERE currency_code = v_code
    LIMIT 1
) THEN
    RETURN TRUE;
END IF;

RETURN FALSE;
END$$


DELIMITER ;

#SELECT req06_currency_exists('eur'); -- false
#SELECT req06_currency_exists('usd'); -- true
#SELECT req06_currency_exists('gbp'); -- true
#SELECT req06_currency_exists('abc'); -- false

