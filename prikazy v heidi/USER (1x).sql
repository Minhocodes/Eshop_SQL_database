-- Vytvoření uživatele

CREATE USER 'eshop_user'@'localhost' IDENTIFIED BY 'Heslo123!';


SELECT User, Host
FROM mysql.user
WHERE User = 'eshop_user';




-- Přiřazení práv uživateli

GRANT SELECT, INSERT, UPDATE, DELETE

ON eshop.*

TO 'eshop_user'@'localhost';

--
SHOW GRANTS FOR 'eshop_user'@'localhost';
--


-- Odebrání některých práv (ukázka REVOKE)

REVOKE SELECT

ON eshop.*

FROM 'eshop_user'@'localhost';

--
SHOW GRANTS FOR 'eshop_user'@'localhost';
--

-- Vytvoření role

CREATE ROLE 'role_zamestnanec';



-- Přiřazení práv roli

GRANT SELECT ON eshop.* TO 'role_zamestnanec';

--
SELECT *
FROM mysql.roles_mapping;
--


-- Přiřazení role uživateli

GRANT 'role_zamestnanec' TO 'eshop_user'@'localhost';



-- Aktivace role (uživatel musí spustit po přihlášení)

SET ROLE 'role_zamestnanec';



-- Smazání role (ukázka)

DROP ROLE 'role_zamestnanec';



-- Smazání uživatele (ukázka)

DROP USER 'eshop_user'@'localhost';



