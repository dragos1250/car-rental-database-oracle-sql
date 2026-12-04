-- =====================================================================
-- 04 - Updating records
-- =====================================================================

-- Helper row: a "Compact" category used by update 1
INSERT INTO Categorii_Vehicule (id_categorie, Nume_categorie, Descriere)
VALUES (13, 'Compact', 'Autovehicule compacte, economice');

-- 1. Update a single record: move vehicle 3 to the "Compact" category
UPDATE Vehicule
SET id_categorie = (SELECT id_categorie FROM Categorii_Vehicule WHERE Nume_categorie = 'Compact')
WHERE id_vehicul = 3;

-- 2. Update several records: +10% salary for sales agents
UPDATE Personal_Angajati
SET Salariu = Salariu * 1.10
WHERE Functie = 'Agent de vânzări';

-- 3. Conditional update: 15% lower daily price for vehicles made before 2015
--    (the sample data has no vehicle that old, so 0 rows are affected)
UPDATE Vehicule
SET Pret_pe_zi = Pret_pe_zi * 0.85
WHERE An_fabricatie < 2015;

-- 4. Update using a subquery: assign contract 5 to client "Popescu Ion"
UPDATE Contract_de_inchiriere
SET id_client = (SELECT id_client FROM Persoane_Clienti WHERE Nume = 'Popescu' AND Prenume = 'Ion')
WHERE id_contract = 5;

-- 5. Reset mileage and damage for vehicles serviced today
--    (affects 0 rows unless a service is recorded for today)
UPDATE Stare_vehicul
SET Kilometraj = 0, Daune = NULL
WHERE id_vehicul IN (SELECT id_vehicul FROM Revizii_auto WHERE Data_Revizie = TRUNC(SYSDATE));

-- 6. Update by date range: mark rentals that ended in the last 30 days as returned
UPDATE Istoric_inchirieri
SET status_inchiriere = 'Returnat'
WHERE data_sfarsit BETWEEN TRUNC(SYSDATE) - 30 AND TRUNC(SYSDATE);

COMMIT;
