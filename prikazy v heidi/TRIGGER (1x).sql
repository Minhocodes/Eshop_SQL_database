DROP TRIGGER IF EXISTS trg_snizeni_skladu;

CREATE TRIGGER trg_snizeni_skladu
AFTER INSERT ON fakturace
FOR EACH ROW
UPDATE zbozi
SET mnozstvi_skladem = mnozstvi_skladem - NEW.pocet_kusu
WHERE ID_zbozi = NEW.ID_zbozi;



SHOW TRIGGERS;

"Po každém vložení položky do fakturace automaticky sníží stav skladu daného zboží."