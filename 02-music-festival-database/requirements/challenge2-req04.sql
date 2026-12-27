USE G51_challange2_music_festival;

DROP PROCEDURE IF EXISTS req04_assign_music_type;
DELIMITER $$

CREATE PROCEDURE req04_assign_music_type()
BEGIN
DECLARE done INT DEFAULT 0;
DECLARE v_band_name VARCHAR(255);
DECLARE new_type VARCHAR(255);

DECLARE cur CURSOR FOR
SELECT b.name
FROM band b
WHERE NOT EXISTS (
    SELECT 1
    FROM song s
    WHERE s.written_by = b.name
      AND s.type_of_music = b.type_of_music
);
DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
OPEN cur;
band_loop: LOOP
FETCH cur INTO v_band_name;
IF done = 1 THEN
    LEAVE band_loop;
END IF;
SELECT type_of_music INTO new_type
FROM (
    SELECT type_of_music, COUNT(*) AS cnt
    FROM song
    WHERE written_by = v_band_name
    GROUP BY type_of_music
    ORDER BY cnt DESC, RAND()
    LIMIT 1
) AS ranked;

UPDATE band
SET type_of_music = new_type
WHERE name = v_band_name;
END LOOP;
CLOSE cur;
END$$

DELIMITER ;

#CALL req04_assign_music_type();
#select * from song;


