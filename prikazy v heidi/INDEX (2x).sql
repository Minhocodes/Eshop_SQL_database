
CREATE UNIQUE INDEX id_dodavatel_nazev
ON dodavatel (Nazev_dodavatele);



CREATE FULLTEXT INDEX zbozi_nazev_popis
ON zbozi (nazev, popis);


#INSERT INTO dodavatel VALUES (7, "Losan");



SELECT *
FROM zbozi
WHERE MATCH(nazev, popis) AGAINST ('zimni' IN NATURAL LANGUAGE MODE);

SHOW INDEX FROM zbozi;

SHOW INDEX FROM dodavatel;

SHOW INDEX FROM zbozi WHERE Index_type = 'FULLTEXT';
SHOW INDEX FROM dodavatel WHERE Key_name LIKE 'idx_%';

SHOW TABLE STATUS LIKE 'dodavatel';
SHOW TABLE STATUS LIKE 'zbozi';






#SHOW INDEX FROM dodavatel WHERE Key_name = 'idx_dodavatel_nazev';

#SHOW FULLTEXT INDEX FROM dodavatel WHERE Key_name = 'zbozi_nazev_popis';



