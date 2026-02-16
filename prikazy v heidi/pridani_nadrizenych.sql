ALTER TABLE zamestnanec
    ADD COLUMN ID_nadrizeny INT NULL AFTER ID_pozice;
    

ALTER TABLE zamestnanec
    ADD CONSTRAINT fk_zamestnanec_nadrizeny
        FOREIGN KEY (ID_nadrizeny)
        REFERENCES zamestnanec(ID_zamestnanec);
        
UPDATE zamestnanec
SET ID_nadrizeny = NULL
WHERE ID_zamestnanec IN (5, 9);

UPDATE zamestnanec
SET ID_nadrizeny = 5
WHERE ID_zamestnanec IN (1, 2, 3, 4, 6);

UPDATE zamestnanec
SET ID_nadrizeny = 9
WHERE ID_zamestnanec IN (7, 8, 10);


