-- 1) Zamknutí tabulky zbozi pro čtení (READ LOCK)

LOCK TABLES zbozi READ;



-- ukázkový SELECT během zamčení (funguje)

SELECT * FROM zbozi;



-- pokus o UPDATE / INSERT by teď neprošel → tabulka je pouze pro READ



-- 2) Odemknutí tabulek

UNLOCK TABLES;







-- 3) Zamknutí tabulky zbozi pro zápis (WRITE LOCK)

LOCK TABLES zbozi WRITE;



-- teď může tento uživatel číst i zapisovat

-- ale všichni ostatní uživatelé musejí čekat



-- ukázkový update během WRITE locku

UPDATE zbozi

SET mnozstvi_skladem = mnozstvi_skladem - 1

WHERE ID_zbozi = 1;



-- 4) Odemknutí tabulek po práci

UNLOCK TABLES;