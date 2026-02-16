1) Tržby podle kategorií



SELECT kategorie.typ AS kategorie, SUM(fakturace.celkova_cena) AS trzba FROM fakturace

JOIN zbozi      ON zbozi.ID_zbozi = fakturace.ID_zbozi

JOIN kategorie  ON kategorie.ID_kategorie = zbozi.ID_kategorie

WHERE fakturace.celkova_cena > 0

GROUP BY kategorie.typ

HAVING SUM(fakturace.celkova_cena) > 2000

ORDER BY trzba DESC;



2) Nejprodávanější zboží (podle součtu počtu kusů)



SELECT zbozi.nazev, SUM(fakturace.pocet_kusu) AS celkem_kusu

FROM fakturace

JOIN zbozi ON zbozi.ID_zbozi = fakturace.ID_zbozi

GROUP BY zbozi.nazev

ORDER BY celkem_kusu DESC

LIMIT 10;



3) Zboží skladem, které se nikdy neobjednalo



SELECT zbozi.ID_zbozi, zbozi.nazev, zbozi.mnozstvi_skladem

FROM zbozi

LEFT JOIN fakturace ON fakturace.ID_zbozi = zbozi.ID_zbozi

WHERE zbozi.mnozstvi_skladem > 0

AND fakturace.ID_zbozi IS NULL;



4) Souhrn objednávek (v_objednavky)



CREATE OR REPLACE VIEW v_objednavky AS

SELECT objednavka.ID_objednavka, objednavka.Datum,

CONCAT(zakaznici.jmeno_zakaznika, ' ', zakaznici.prijmeni_zakaznika) AS zakaznik,

SUM(fakturace.celkova_cena) AS celkova_cena

FROM objednavka

JOIN zakaznici ON zakaznici.ID_zakaznika = objednavka.ID_zakaznika

JOIN fakturace ON fakturace.ID_objednavka = objednavka.ID_objednavka

GROUP BY objednavka.ID_objednavka, objednavka.Datum, zakaznik

HAVING SUM(fakturace.celkova_cena) > 1000;











# **==================== ZAPOCET RDBS ====================**



##### ===================================================================

##### **a) SELECT (4x), složitější varianty selectu (možné mít jich i více)**

##### ===================================================================





###### a1) jeden SELECT vypočte průměrný počet záznamů na jednu tabulku v DB

###### =====================================================================

###### ("Průměrný počet záznamů na tabulku")



SELECT AVG(pocet) AS prumerny_pocet_zaznamu_na_tabulku FROM (

SELECT COUNT(*) AS pocet FROM dodavatel

UNION ALL

SELECT COUNT(*) FROM fakturace

UNION ALL

SELECT COUNT(*) FROM kategorie

UNION ALL

SELECT COUNT(*) FROM objednavka

UNION ALL

SELECT COUNT(*) FROM pozice_zam

UNION ALL

SELECT COUNT(*) FROM zakaznici

UNION ALL

SELECT COUNT(*) FROM zamestnanec

UNION ALL

SELECT COUNT(*) FROM zbozi

) prumer;





###### a2) jeden SELECT bude obsahovat vnořený SELECT (select v selectu)

###### =================================================================

###### ("Zákazníci, kteří utratili víc než průměr všech zákazníků")



SELECT

    z.ID_zakaznika,

    CONCAT(z.jmeno_zakaznika, ' ', z.prijmeni_zakaznika) AS zakaznik,

    SUM(f.celkova_cena) AS celkova_utrata

FROM zakaznici z

JOIN objednavka o  ON o.ID_zakaznika   = z.ID_zakaznika

JOIN fakturace f   ON f.ID_objednavka  = o.ID_objednavka

GROUP BY z.ID_zakaznika, zakaznik

HAVING SUM(f.celkova_cena) >

(

    SELECT AVG(celkova_na_zakaznika)

    FROM (

        SELECT

            SUM(f2.celkova_cena) AS celkova_na_zakaznika

        FROM zakaznici z2

        JOIN objednavka o2 ON o2.ID_zakaznika  = z2.ID_zakaznika

        JOIN fakturace f2  ON f2.ID_objednavka = o2.ID_objednavka

        GROUP BY z2.ID_zakaznika

    ) t2

)

ORDER BY celkova_utrata DESC;





###### a3) jeden SELECT bude obsahovat nějakou analytickou funkci (SUM OVER, COUNT OVER,

###### AVG OVER, ROW_NUMBER, RANK, …) spolu s agregační klauzulí GROUP BY

###### ================================================================================

###### ("Tržby za zboží + podíl na tržbách kategorie - analytická funkce")



SELECT

    k.typ AS kategorie,

    z.nazev AS zbozi,

    SUM(f.celkova_cena) AS trzba_zbozi,

    SUM(SUM(f.celkova_cena)) OVER (PARTITION BY k.typ) AS trzba_kategorie,

    ROUND(

        100 * SUM(f.celkova_cena) /

        SUM(SUM(f.celkova_cena)) OVER (PARTITION BY k.typ),

        2

    ) AS podil_v_kategorii_procent

FROM fakturace f

JOIN zbozi z     ON z.ID_zbozi      = f.ID_zbozi

JOIN kategorie k ON k.ID_kategorie  = z.ID_kategorie

GROUP BY k.typ, z.nazev

ORDER BY k.typ, trzba_zbozi DESC;





###### a4) jeden SELECT bude řešit rekurzi (recursive CTE) nebo hierarchii (SELF JOIN) – bude

###### potřebovat tabulku v DB s rekurzivní relací

###### ======================================================================================

###### ("Hierarchie zaměstnanců")



SELECT

    z.ID_zamestnanec,

    z.jmeno      AS jmeno_zamestnance,

    z.prijmeni   AS prijmeni_zamestnance,

    n.ID_zamestnanec AS ID_nadrizeneho,

    n.jmeno      AS jmeno_nadrizeneho,

    n.prijmeni   AS prijmeni_nadrizeneho

FROM zamestnanec z

LEFT JOIN zamestnanec n

       ON z.ID_nadrizeny = n.ID_zamestnanec

ORDER BY ID_nadrizeneho, z.ID_zamestnanec;





##### ==================================================================

##### b) VIEW (1x) s podstatnými informacemi z několika tabulek najednou

##### ==================================================================





###### b1) alespoň tři tabulky, mezi informacemi nemají figurovat FK a nedůležité informace

###### ====================================================================================

###### ("Prehled objednavek VIEW")



CREATE OR REPLACE VIEW v_prehled_objednavek AS

SELECT

    o.ID_objednavka,

    o.Datum,

    CONCAT(z.jmeno_zakaznika, ' ', z.prijmeni_zakaznika) AS zakaznik,

    CONCAT(za.jmeno, ' ', za.prijmeni) AS zamestnanec,

    SUM(f.celkova_cena) AS celkova_cena

FROM objednavka o

JOIN zakaznici z   ON o.ID_zakaznika   = z.ID_zakaznika

JOIN zamestnanec za ON o.ID_zamestnanec = za.ID_zamestnanec

JOIN fakturace f   ON f.ID_objednavka  = o.ID_objednavka

GROUP BY

    o.ID_objednavka,

    o.Datum,

    zakaznik,

    zamestnanec;

=================



SELECT *

FROM v_prehled_objednavek

ORDER BY ID_objednavka ASC;





##### ===============================================

##### C) INDEX (2x), indexový soubor nad nějakým sloupcem tabulky

##### ===============================================

###### ("alespoň jeden netriviální unikátní indexový soubor a jeden fulltextový indexový soubor")







* ###### jeden indexovy



CREATE UNIQUE INDEX idx_dodavatel_nazev

ON dodavatel (Nazev_dodavatele);

##### uz jsem pouzil nazev "idx_dodavatel-nazev"     ZMENIT!!!
##### doplnit do dodavatele dalsiho a ujistit se zda se to ohlídá 

* jeden fulltextovy



CREATE FULLTEXT INDEX ft_zbozi_nazev_popis

ON zbozi (nazev, popis);

##### uz jsem pouzil nazev "ft_zbozi_nazev_popis"   ZMENIT!!!

========================================



SELECT *

FROM zbozi

WHERE MATCH(nazev, popis) AGAINST ('kabel' IN NATURAL LANGUAGE MODE);







##### =========================================================================

##### D) FUNCTION (1x), která bude realizovat výpočet nějaké hodnoty z dat v DB

##### =========================================================================

###### ("funkce f_celkovy_obrat() spočítá a vrátí celkový obrat e-shopu jako součet všech hodnot celkova_cena z tabulky fakturace")





DROP FUNCTION IF EXISTS f_celkovy_obrat;



CREATE FUNCTION f_celkovy_obrat()

RETURNS DECIMAL(10,2)

DETERMINISTIC

RETURN (

    SELECT COALESCE(SUM(celkova_cena), 0)

    FROM fakturace

);





=======================================



SELECT f_celkovy_obrat() AS celkovy_obrat_eshopu;





##### ===================================================================================

##### E) PROCEDURE (1x), která bude používat 1x CURSOR a také 1x ošetření chyb (HANDLER /

##### TRY…CATCH / RAISE / EXCEPTION - dle zvoleného DBMS)

##### ===================================================================================

###### ("např. vytvoří a naplní novou tabulku informacemi o náhodných slevách na vybrané

###### výrobky, nebo zákazníkům vygeneruje slevové bonusy podle určitých podmínek, apod.")



=============================

1) pomocna tabulka pro slevy:

=============================



CREATE TABLE IF NOT EXISTS slevy (

    ID_sleva INT AUTO_INCREMENT PRIMARY KEY,

    ID_zbozi INT,

    sleva_procent INT,

    datum DATETIME,

    FOREIGN KEY (ID_zbozi) REFERENCES zbozi(ID_zbozi)

);



=============

2) PROCEDURE

=============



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






=====================

3. spusteni procedury

=====================



CALL naplnit_slevy();



==========================

4) Kontrola vlozenych dat

==========================



SELECT * FROM slevy;







##### ========================================================

##### F) TRIGGER (1x), který ošetří práci uživatele s daty DB

##### ========================================================



DROP TRIGGER IF EXISTS trg_snizeni_skladu;

CREATE TRIGGER trg_snizeni_skladu
AFTER INSERT ON fakturace
FOR EACH ROW
UPDATE zbozi
SET mnozstvi_skladem = mnozstvi_skladem - NEW.pocet_kusu
WHERE ID_zbozi = NEW.ID_zbozi;


#####
SHOW TRIGGERS;
#####


##### ====================================================================

##### G) TRANSACTION (1x) použít v některé z předchozích procedur / funkcí

##### ====================================================================


START TRANSACTION;

INSERT INTO objednavka (Datum, ID_zakaznika, ID_zamestnanec)
VALUES (NOW(), 1, 5);

SET @new_id_objednavka = LAST_INSERT_ID();

INSERT INTO fakturace (ID_objednavka, ID_zbozi, pocet_kusu, celkova_cena)
VALUES (@new_id_objednavka, 10, 2, 499.00);

COMMIT;

("misto commit pri zruseni transakce - napsat ROLLBACK")



#####
SELECT *
FROM objednavka
ORDER BY ID_objednavka DESC
LIMIT 1;
#####



##### ========================================================================

##### H) USER - mít předem připravené příkazy na ukázku práce s účty uživatelů

##### ========================================================================



-- 1) Vytvoření uživatele

CREATE USER 'eshop_user'@'localhost' IDENTIFIED BY 'Heslo123';



-- 2) Přiřazení práv uživateli

GRANT SELECT, INSERT, UPDATE, DELETE

ON eshop.*

TO 'eshop_user'@'localhost';



-- 3) Odebrání některých práv (ukázka REVOKE)

REVOKE INSERT, UPDATE

ON eshop.*

FROM 'eshop_user'@'localhost';



-- 4) Ukázka přihlášení (pro text seminárky, NEprovádí se v SQL):

-- mysql -u eshop_user -p

-- SHOW DATABASES;



-- 5) Vytvoření role

CREATE ROLE 'role_zamestnanec';



-- 6) Přiřazení práv roli

GRANT SELECT ON eshop.* TO 'role_zamestnanec';



-- 7) Přiřazení role uživateli

GRANT 'role_zamestnanec' TO 'eshop_user'@'localhost';



-- 8) Aktivace role (uživatel musí spustit po přihlášení)

-- SET ROLE 'role_zamestnanec';



-- 9) Smazání role (ukázka)

DROP ROLE 'role_zamestnanec';



-- 10) Smazání uživatele (ukázka)

DROP USER 'eshop_user'@'localhost';





##### ==================================================================

##### I) LOCK - mít předem připravené příkazy na ukázku zamykání tabulek

##### ==================================================================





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







##### =================================================

##### J) ORM – umět používat objektově-relační mapování

##### =================================================





===== INSTALACE =====

pip install sqlalchemy pymysql





===== IMPORT DATABAZE =====

from sqlalchemy import (

    create_engine, Column, Integer, String, DECIMAL, DateTime, ForeignKey, func

)

from sqlalchemy.orm import declarative_base, relationship, Session



# připojení k tvé DB (uživatele/heslo si uprav)

engine = create_engine("mysql+pymysql://root:heslo@localhost/eshop", echo=False)

Base = declarative_base()



class Kategorie(Base):

    __tablename__ = "kategorie"



    ID_kategorie = Column(Integer, primary_key=True)

    typ = Column(String(255))



    zbozi = relationship("Zbozi", back_populates="kategorie")





class Zbozi(Base):

    __tablename__ = "zbozi"



    ID_zbozi = Column(Integer, primary_key=True)

    nazev = Column(String(255))

    popis = Column(String(255))

    cena = Column(DECIMAL(10, 2))

    mnozstvi_skladem = Column(Integer)

    ID_kategorie = Column(Integer, ForeignKey("kategorie.ID_kategorie"))

    ID_dodavatel = Column(Integer)



    kategorie = relationship("Kategorie", back_populates="zbozi")

    fakturace = relationship("Fakturace", back_populates="zbozi")





class Fakturace(Base):

    __tablename__ = "fakturace"



    ID_faktura = Column(Integer, primary_key=True, autoincrement=True)

    ID_zbozi = Column(Integer, ForeignKey("zbozi.ID_zbozi"))

    ID_objednavka = Column(Integer)

    pocet_kusu = Column(Integer)

    celkova_cena = Column(DECIMAL(10, 2))



    zbozi = relationship("Zbozi", back_populates="fakturace")





===== Tržby podle kategorií pomocí ORM =====



with Session(engine) as session:

    vysledky = (

        session.query(

            Kategorie.typ.label("kategorie"),

            func.sum(Fakturace.celkova_cena).label("trzba")

        )

        .join(Zbozi, Zbozi.ID_kategorie == Kategorie.ID_kategorie)

        .join(Fakturace, Fakturace.ID_zbozi == Zbozi.ID_zbozi)

        .filter(Fakturace.celkova_cena > 0)

        .group_by(Kategorie.typ)

        .having(func.sum(Fakturace.celkova_cena) > 2000)

        .order_by(func.sum(Fakturace.celkova_cena).desc())

        .all()

    )



    for radek in vysledky:

        print(radek.kategorie, radek.trzba)




##### Pomocí SQLAlchemy ORM byly databázové tabulky mapovány na Python třídy. Následně byl vytvořen objektový dotaz s využitím join, group_by, having a agregační funkce sum, který vypočítá tržby podle kategorií bez nutnosti psát přímé SQL.
