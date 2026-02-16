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

"Prehled objednavek VIEW"

SELECT *
FROM v_prehled_objednavek
ORDER BY ID_objednavka ASC;
