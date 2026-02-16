START TRANSACTION;

INSERT INTO objednavka (Datum, ID_zakaznika, ID_zamestnanec)
VALUES (NOW(), 1, 5);

SET @new_id_objednavka = LAST_INSERT_ID();

INSERT INTO fakturace (ID_objednavka, ID_zbozi, pocet_kusu, celkova_cena)
VALUES (@new_id_objednavka, 10, 2, 499.00);

COMMIT;




SELECT *
FROM objednavka
ORDER BY ID_objednavka DESC;

"V jedné transakci vytvoříš objednávku a k ní fakturační položku tak, aby se buď uložilo všechno, nebo nic."
"PRIDAT ROLLBACK pri duplikatu aby se to nepridalo"