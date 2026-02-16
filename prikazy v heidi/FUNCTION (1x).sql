DROP FUNCTION IF EXISTS f_celkovy_obrat;

CREATE FUNCTION f_celkovy_obrat()
RETURNS DECIMAL(10,2)
DETERMINISTIC
RETURN (
    SELECT COALESCE(SUM(celkova_cena), 0)
    FROM fakturace
);


SELECT f_celkovy_obrat() AS celkovy_obrat_eshopu;

"funkce f_celkovy_obrat() spočítá a vrátí celkový obrat e-shopu jako součet všech hodnot celkova_cena z tabulky fakturace"