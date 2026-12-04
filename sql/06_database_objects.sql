-- =====================================================================
-- 06 - Other database objects: view, index, synonym, sequence, trigger
-- =====================================================================

-- 1. View: vehicles that are not rented right now
CREATE OR REPLACE VIEW Vehicule_Disponibile AS
SELECT v.id_vehicul, v.Marca, v.Model, v.Pret_pe_zi
FROM Vehicule v
WHERE NOT EXISTS (
    SELECT 1
    FROM Contract_de_inchiriere c
    WHERE c.id_vehicul = v.id_vehicul
      AND SYSDATE BETWEEN c.data_inceput AND c.data_incheiere
);

SELECT * FROM Vehicule_Disponibile;

-- 2. Index: speeds up searches by make
CREATE INDEX idx_vehicule_marca ON Vehicule(Marca);

-- 3. Synonym: alias for Persoane_Clienti
--    (requires the CREATE SYNONYM privilege)
CREATE SYNONYM clienti_simplificat FOR Persoane_Clienti;

SELECT * FROM clienti_simplificat;

-- 4. Sequence: generates new contract ids (sample data uses 1-12)
CREATE SEQUENCE seq_contract START WITH 13 INCREMENT BY 1 NOCACHE;

-- 5. Trigger: default Data_platii to SYSDATE when it is not provided
CREATE OR REPLACE TRIGGER trg_plati_data_platii
BEFORE INSERT ON Plati
FOR EACH ROW
BEGIN
    IF :NEW.Data_platii IS NULL THEN
        :NEW.Data_platii := SYSDATE;
    END IF;
END;
/

-- Demo: the payment date is filled in automatically
-- INSERT INTO Plati (id_plata, id_contract, Suma) VALUES (15, 11, 100.00);
-- SELECT * FROM Plati WHERE id_plata = 15;
