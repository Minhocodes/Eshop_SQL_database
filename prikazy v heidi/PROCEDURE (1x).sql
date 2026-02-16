CREATE TABLE IF NOT EXISTS slevy (

    ID_sleva INT AUTO_INCREMENT PRIMARY KEY,

    ID_zbozi INT,

    sleva_procent INT,

    datum DATETIME,

    FOREIGN KEY (ID_zbozi) REFERENCES zbozi(ID_zbozi)

);





DELIMITER //

CREATE PROCEDURE naplnit_slevy()
BEGIN
  DECLARE done INT DEFAULT 0;
  DECLARE v_id_zbozi INT;
  DECLARE v_sleva INT;

  DECLARE cur CURSOR FOR
    SELECT ID_zbozi FROM zbozi;

  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

  OPEN cur;

  slevy_loop: LOOP
    FETCH cur INTO v_id_zbozi;

    IF done = 1 THEN
      LEAVE slevy_loop;
    END IF;

    SET v_sleva = FLOOR(5 + (RAND() * 26));

    INSERT INTO slevy (ID_zbozi, sleva_procent, datum)
    VALUES (v_id_zbozi, v_sleva, NOW());
  END LOOP;

  CLOSE cur;
END//

DELIMITER ;




CALL naplnit_slevy();


SELECT * FROM slevy;


"např. vytvoří a naplní novou tabulku informacemi o náhodných slevách na vybrané výrobky, nebo zákazníkům vygeneruje slevové bonusy podle určitých podmínek, apod."