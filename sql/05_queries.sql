-- =====================================================================
-- 05 - 20 example queries
-- =====================================================================

-- 1. Single-row function: customer names in upper case
SELECT UPPER(Nume) AS Nume_Uppercase, UPPER(Prenume) AS Prenume_Uppercase
FROM Persoane_Clienti;

-- 2. Group function: number of vehicles per category
SELECT id_categorie, COUNT(*) AS Total_Vehicule
FROM Vehicule
GROUP BY id_categorie;

-- 3. CASE: vehicle condition based on mileage
SELECT id_vehicul,
       CASE
           WHEN Kilometraj < 10000 THEN 'Noua'
           WHEN Kilometraj BETWEEN 10000 AND 50000 THEN 'Putin-folosit'
           ELSE 'Folosita'
       END AS Stare_Vehicul
FROM Stare_vehicul;

-- 4. DECODE: licence type descriptions
SELECT id_client,
       DECODE(Tip_permis, 'B', 'Auto', 'C', 'Camion', 'A', 'Motocicleta', 'Alt Tip') AS Tip_Permis
FROM Permise_auto;

-- 5. Nested query: the vehicle(s) rented most recently
SELECT Marca, Model
FROM Vehicule
WHERE id_vehicul IN (SELECT id_vehicul
                     FROM Istoric_inchirieri
                     WHERE data_sfarsit = (SELECT MAX(data_sfarsit) FROM Istoric_inchirieri));

-- 6. GROUP BY with HAVING: categories with more than 2 vehicles
SELECT cv.Nume_categorie, v.id_categorie, COUNT(*) AS Total_Vehicule
FROM Vehicule v
JOIN Categorii_Vehicule cv ON v.id_categorie = cv.id_categorie
GROUP BY cv.Nume_categorie, v.id_categorie
HAVING COUNT(*) > 2;

-- 7. UNION: vehicles in contracts or in the rental history
SELECT id_vehicul FROM Contract_de_inchiriere
UNION
SELECT id_vehicul FROM Istoric_inchirieri;

-- 8. INTERSECT: vehicles in both contracts and the rental history
SELECT id_vehicul FROM Contract_de_inchiriere
INTERSECT
SELECT id_vehicul FROM Istoric_inchirieri;

-- 9. MINUS: vehicles in contracts but without rental history
SELECT id_vehicul FROM Contract_de_inchiriere
MINUS
SELECT id_vehicul FROM Istoric_inchirieri;

-- 10. AVG: average daily price per category
SELECT id_categorie, AVG(Pret_pe_zi) AS Pret_Mediu
FROM Vehicule
GROUP BY id_categorie;

-- 11. INNER JOIN: clients with the vehicles they rented
SELECT c.Nume, c.Prenume, v.Marca, v.Model
FROM Persoane_Clienti c
JOIN Contract_de_inchiriere ci ON c.id_client = ci.id_client
JOIN Vehicule v ON ci.id_vehicul = v.id_vehicul;

-- 12. LEFT JOIN: all vehicles and their contracts, if any
SELECT v.Marca, v.Model, ci.id_contract
FROM Vehicule v
LEFT JOIN Contract_de_inchiriere ci ON v.id_vehicul = ci.id_vehicul;

-- 13. SUM: total payments per contract
SELECT id_contract, SUM(Suma) AS Total_Plati
FROM Plati
GROUP BY id_contract;

-- 14. ORDER BY: maintenance records, latest first
SELECT id_vehicul, Data_Revizie, Cost_revizie
FROM Revizii_auto
ORDER BY Data_Revizie DESC;

-- 15. SYSDATE: contracts active right now
SELECT id_contract, id_client, id_vehicul
FROM Contract_de_inchiriere
WHERE SYSDATE BETWEEN data_inceput AND data_incheiere;

-- 16. NVL: replace missing notes
SELECT id_vehicul, NVL(Alte_observatii, 'Nicio observatie') AS Observatii
FROM Stare_vehicul;

-- 17. Most expensive vehicle per day
SELECT Marca, Model, Pret_pe_zi
FROM Vehicule
WHERE Pret_pe_zi = (SELECT MAX(Pret_pe_zi) FROM Vehicule);

-- 18. Contract that generated the highest payments
SELECT id_contract, SUM(Suma) AS Total_Plati
FROM Plati
GROUP BY id_contract
ORDER BY Total_Plati DESC
FETCH FIRST 1 ROW ONLY;

-- 19. TRUNC: payments made today
SELECT id_plata, Suma, Data_platii
FROM Plati
WHERE TRUNC(Data_platii) = TRUNC(SYSDATE);

-- 20. Feedback sorted by rating, then date
SELECT id_feedback, Rating, Comentarii, Data_feedback
FROM Feedback_clienti
ORDER BY Rating DESC, Data_feedback DESC;
