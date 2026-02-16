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
) t;


"Průměrný počet záznamů na tabulku"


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


"Zákazníci, kteří utratili víc než průměr všech zákazníků"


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


"Tržby za zboží + podíl na tržbách kategorie - analytická funkce"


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



"Hierarchie zaměstnanců"


WITH RECURSIVE hierarchie AS (
  
  SELECT
    ID_zamestnanec,
    jmeno,
    prijmeni,
    ID_nadrizeny,
    0 AS level,
    CAST(CONCAT(jmeno, ' ', prijmeni) AS CHAR(1000)) AS cesta
  FROM zamestnanec
  WHERE ID_nadrizeny IS NULL

  UNION ALL

  
  SELECT
    z.ID_zamestnanec,
    z.jmeno,
    z.prijmeni,
    z.ID_nadrizeny,
    h.level + 1 AS level,
    CONCAT(h.cesta, ' > ', z.jmeno, ' ', z.prijmeni) AS cesta
  FROM zamestnanec z
  JOIN hierarchie h
    ON z.ID_nadrizeny = h.ID_zamestnanec
)
SELECT *
FROM hierarchie
ORDER BY cesta;


"Rekurzivně vypisuji hiearchii zaměstnanců - od nejvyšších nadřízených až po všechny podřízené
