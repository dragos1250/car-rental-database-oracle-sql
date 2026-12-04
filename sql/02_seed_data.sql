-- =====================================================================
-- 02 - Sample data (fictional; CNP values and phone numbers are fake)
-- Categories and vehicles come from the original project; the rest is
-- generated sample data that fits the schema.
-- =====================================================================

-- Categorii_Vehicule
INSERT INTO Categorii_Vehicule VALUES (1,  'Sedan',       'Autovehicule de dimensiuni medii, potrivite pentru familie');
INSERT INTO Categorii_Vehicule VALUES (2,  'SUV',         'Vehicule sport de teren, versatile, ideale pentru drumuri grele');
INSERT INTO Categorii_Vehicule VALUES (3,  'Hatchback',   'Autovehicule mici, perfecte pentru oras');
INSERT INTO Categorii_Vehicule VALUES (4,  'Coupe',       'Autovehicule sport, cu design aerodinamic');
INSERT INTO Categorii_Vehicule VALUES (5,  'Convertible', 'Masini cu acoperis retractabil, pentru zile insorite');
INSERT INTO Categorii_Vehicule VALUES (6,  'Pick-up',     'Vehicule de transport, cu spatiu mare de incarcare');
INSERT INTO Categorii_Vehicule VALUES (7,  'Minivan',     'Vehicule mari, pentru transportul multor pasageri');
INSERT INTO Categorii_Vehicule VALUES (8,  'Crossover',   'Vehicule cu design modern si spatiu mare');
INSERT INTO Categorii_Vehicule VALUES (9,  'Wagon',       'Masini de dimensiuni mari, cu spatiu pentru bagaje');
INSERT INTO Categorii_Vehicule VALUES (10, 'Sport',       'Masini cu performante ridicate si design sportiv');
INSERT INTO Categorii_Vehicule VALUES (11, 'Electric',    'Vehicule electrice, economice si ecologice');
INSERT INTO Categorii_Vehicule VALUES (12, 'Hybrid',      'Masini care combina motorul electric cu motorul pe combustibil');

-- Vehicule (id, category, make, model, year, price per day)
INSERT INTO Vehicule VALUES (1,  1, 'Ford',     'Fiesta',   2018,  45.00);
INSERT INTO Vehicule VALUES (2,  1, 'Toyota',   'Yaris',    2020,  50.00);
INSERT INTO Vehicule VALUES (3,  2, 'BMW',      'Serie 3',  2019,  85.00);
INSERT INTO Vehicule VALUES (4,  2, 'Mercedes', 'C-Class',  2022,  90.00);
INSERT INTO Vehicule VALUES (5,  3, 'Toyota',   'RAV4',     2021, 100.00);
INSERT INTO Vehicule VALUES (6,  3, 'Jeep',     'Cherokee', 2020, 120.00);
INSERT INTO Vehicule VALUES (7,  4, 'Mercedes', 'Actros',   2017, 200.00);
INSERT INTO Vehicule VALUES (8,  4, 'Volvo',    'FH16',     2018, 220.00);
INSERT INTO Vehicule VALUES (9,  5, 'Honda',    'CBR500R',  2021,  40.00);
INSERT INTO Vehicule VALUES (10, 5, 'Yamaha',   'MT-07',    2020,  38.00);
INSERT INTO Vehicule VALUES (11, 6, 'Toyota',   'Prius',    2022, 150.00);
INSERT INTO Vehicule VALUES (12, 6, 'Honda',    'Insight',  2021, 145.00);
INSERT INTO Vehicule VALUES (13, 7, 'Tesla',    'Model 3',  2023, 180.00);
INSERT INTO Vehicule VALUES (14, 7, 'Nissan',   'Leaf',     2022, 170.00);
INSERT INTO Vehicule VALUES (15, 8, 'BMW',      'Z4',       2021, 200.00);
INSERT INTO Vehicule VALUES (16, 1, 'Ford',     'Focus',    2019,  55.00);

-- Persoane_Clienti (id, last name, first name, phone)
INSERT INTO Persoane_Clienti (id_client, Nume, Prenume, Telefon) VALUES (1,  'Popescu',    'Ion',       '0721000001');
INSERT INTO Persoane_Clienti (id_client, Nume, Prenume, Telefon) VALUES (2,  'Ionescu',    'Ana',       '0721000002');
INSERT INTO Persoane_Clienti (id_client, Nume, Prenume, Telefon) VALUES (3,  'Vasilescu',  'Mihai',     '0721000003');
INSERT INTO Persoane_Clienti (id_client, Nume, Prenume, Telefon) VALUES (4,  'Constantin', 'Elena',     '0721000004');
INSERT INTO Persoane_Clienti (id_client, Nume, Prenume, Telefon) VALUES (5,  'Diaconu',    'Andrei',    '0721000005');
INSERT INTO Persoane_Clienti (id_client, Nume, Prenume, Telefon) VALUES (6,  'Munteanu',   'Ioana',     '0721000006');
INSERT INTO Persoane_Clienti (id_client, Nume, Prenume, Telefon) VALUES (7,  'Stoica',     'Radu',      '0721000007');
INSERT INTO Persoane_Clienti (id_client, Nume, Prenume, Telefon) VALUES (8,  'Marin',      'Cristina',  '0721000008');
INSERT INTO Persoane_Clienti (id_client, Nume, Prenume, Telefon) VALUES (9,  'Dobre',      'Alexandru', '0721000009');
INSERT INTO Persoane_Clienti (id_client, Nume, Prenume, Telefon) VALUES (10, 'Neagu',      'Daniela',   '0721000010');

-- Personal_Angajati
INSERT INTO Personal_Angajati VALUES (1, 'Ionescu',    'Maria',    '1000000000001', 'Manager',          DATE '2019-03-15', 'maria.ionescu@example.com',     '0731000001', 'Bucuresti, Sector 1', 7500.00, 0);
INSERT INTO Personal_Angajati VALUES (2, 'Georgescu',  'Andrei',   '1000000000002', 'Agent de vânzări', DATE '2021-06-01', 'andrei.georgescu@example.com',  '0731000002', 'Bucuresti, Sector 2', 4200.00, 300.00);
INSERT INTO Personal_Angajati VALUES (3, 'Dumitrescu', 'Elena',    '2000000000003', 'Agent de vânzări', DATE '2022-02-10', 'elena.dumitrescu@example.com',  '0731000003', 'Bucuresti, Sector 3', 4100.00, 250.00);
INSERT INTO Personal_Angajati VALUES (4, 'Stan',       'Mihai',    '1000000000004', 'Agent de vânzări', DATE '2023-09-18', 'mihai.stan@example.com',        '0731000004', 'Bucuresti, Sector 4', 3900.00, 200.00);
INSERT INTO Personal_Angajati VALUES (5, 'Marinescu',  'Cristina', '2000000000005', 'Mecanic',          DATE '2020-11-05', 'cristina.marinescu@example.com','0731000005', 'Bucuresti, Sector 5', 5000.00, 0);
INSERT INTO Personal_Angajati VALUES (6, 'Radu',       'Vlad',     '1000000000006', 'Contabil',         DATE '2021-01-20', 'vlad.radu@example.com',         '0731000006', 'Bucuresti, Sector 6', 5200.00, 0);

-- Contract_de_inchiriere (id, employee, client, vehicle, start, end)
INSERT INTO Contract_de_inchiriere VALUES (1,  2, 1,  1,  DATE '2025-01-10', DATE '2025-01-15');
INSERT INTO Contract_de_inchiriere VALUES (2,  3, 2,  3,  DATE '2025-02-01', DATE '2025-02-05');
INSERT INTO Contract_de_inchiriere VALUES (3,  2, 3,  5,  DATE '2025-02-14', DATE '2025-02-20');
INSERT INTO Contract_de_inchiriere VALUES (4,  4, 4,  2,  DATE '2025-03-03', DATE '2025-03-07');
INSERT INTO Contract_de_inchiriere VALUES (5,  3, 5,  8,  DATE '2025-04-12', DATE '2025-04-19');
INSERT INTO Contract_de_inchiriere VALUES (6,  2, 6,  13, DATE '2025-05-20', DATE '2025-05-25');
INSERT INTO Contract_de_inchiriere VALUES (7,  4, 7,  10, DATE '2025-06-01', DATE '2025-06-04');
INSERT INTO Contract_de_inchiriere VALUES (8,  3, 8,  15, DATE '2025-07-15', DATE '2025-07-22');
INSERT INTO Contract_de_inchiriere VALUES (9,  2, 9,  6,  DATE '2025-09-02', DATE '2025-09-09');
INSERT INTO Contract_de_inchiriere VALUES (10, 4, 10, 11, DATE '2025-10-10', DATE '2025-10-14');
-- Two contracts that are active "today", so the SYSDATE queries return rows
INSERT INTO Contract_de_inchiriere VALUES (11, 3, 1,  4,  TRUNC(SYSDATE) - 2, TRUNC(SYSDATE) + 3);
INSERT INTO Contract_de_inchiriere VALUES (12, 2, 3,  12, TRUNC(SYSDATE) - 1, TRUNC(SYSDATE) + 5);

-- Plati (id, contract, amount, date)
INSERT INTO Plati VALUES (1,  1,  225.00,  DATE '2025-01-10');
INSERT INTO Plati VALUES (2,  2,  340.00,  DATE '2025-02-01');
INSERT INTO Plati VALUES (3,  3,  600.00,  DATE '2025-02-14');
INSERT INTO Plati VALUES (4,  4,  200.00,  DATE '2025-03-03');
INSERT INTO Plati VALUES (5,  5,  1540.00, DATE '2025-04-12');
INSERT INTO Plati VALUES (6,  6,  750.00,  DATE '2025-05-20');
INSERT INTO Plati VALUES (7,  7,  120.00,  DATE '2025-06-01');
INSERT INTO Plati VALUES (8,  8,  1400.00, DATE '2025-07-15');
INSERT INTO Plati VALUES (9,  9,  840.00,  DATE '2025-09-02');
INSERT INTO Plati VALUES (10, 10, 580.00,  DATE '2025-10-10');
INSERT INTO Plati VALUES (11, 3,  150.00,  DATE '2025-02-20');
INSERT INTO Plati VALUES (12, 5,  200.00,  DATE '2025-04-19');
INSERT INTO Plati VALUES (13, 11, 450.00,  TRUNC(SYSDATE) - 2);
INSERT INTO Plati VALUES (14, 12, 870.00,  TRUNC(SYSDATE));

-- Plati_Istoric (id, payment, method)
INSERT INTO Plati_Istoric VALUES (1,  1,  'Card');
INSERT INTO Plati_Istoric VALUES (2,  2,  'Numerar');
INSERT INTO Plati_Istoric VALUES (3,  3,  'Card');
INSERT INTO Plati_Istoric VALUES (4,  4,  'Transfer bancar');
INSERT INTO Plati_Istoric VALUES (5,  5,  'Card');
INSERT INTO Plati_Istoric VALUES (6,  6,  'Card');
INSERT INTO Plati_Istoric VALUES (7,  7,  'Numerar');
INSERT INTO Plati_Istoric VALUES (8,  8,  'Transfer bancar');
INSERT INTO Plati_Istoric VALUES (9,  9,  'Card');
INSERT INTO Plati_Istoric VALUES (10, 10, 'Card');
INSERT INTO Plati_Istoric VALUES (11, 11, 'Numerar');
INSERT INTO Plati_Istoric VALUES (12, 12, 'Card');
INSERT INTO Plati_Istoric VALUES (13, 13, 'Card');
INSERT INTO Plati_Istoric VALUES (14, 14, 'Numerar');

-- Revizii_auto (id, vehicle, date, description, cost)
INSERT INTO Revizii_auto VALUES (1, 1,  DATE '2024-11-10', 'Schimb ulei si filtre',                    250.00);
INSERT INTO Revizii_auto VALUES (2, 3,  DATE '2024-12-02', 'Inlocuire placute de frana',               420.00);
INSERT INTO Revizii_auto VALUES (3, 5,  DATE '2025-01-20', 'Revizie generala',                         650.00);
INSERT INTO Revizii_auto VALUES (4, 8,  DATE '2025-03-15', 'Schimb ulei, verificare suspensie',        900.00);
INSERT INTO Revizii_auto VALUES (5, 13, DATE '2025-04-28', 'Verificare baterie si sistem de racire',   300.00);
INSERT INTO Revizii_auto VALUES (6, 10, DATE '2025-05-10', 'Schimb lant si ulei',                      180.00);
INSERT INTO Revizii_auto VALUES (7, 2,  DATE '2025-08-05', 'Echilibrare roti si geometrie',            200.00);
INSERT INTO Revizii_auto VALUES (8, 15, DATE '2025-09-12', 'Revizie generala',                         700.00);

-- Penalizari_contract (id, contract, reason, amount)
INSERT INTO Penalizari_contract VALUES (1, 3, 'Intarziere returnare', 75.00);
INSERT INTO Penalizari_contract VALUES (2, 5, 'Daune caroserie',      350.00);
INSERT INTO Penalizari_contract VALUES (3, 8, 'Combustibil lipsa',    50.00);
INSERT INTO Penalizari_contract VALUES (4, 9, 'Curatenie speciala',   40.00);

-- Asigurari_Vehicule (id, vehicle, type, start, end, insured sum)
INSERT INTO Asigurari_Vehicule VALUES (1,  1,  'RCA',   DATE '2025-01-01', DATE '2025-12-31', 8000.000);
INSERT INTO Asigurari_Vehicule VALUES (2,  3,  'CASCO', DATE '2025-01-01', DATE '2025-12-31', 30000.000);
INSERT INTO Asigurari_Vehicule VALUES (3,  5,  'CASCO', DATE '2025-01-01', DATE '2025-12-31', 25000.000);
INSERT INTO Asigurari_Vehicule VALUES (4,  8,  'RCA',   DATE '2025-01-01', DATE '2025-12-31', 60000.000);
INSERT INTO Asigurari_Vehicule VALUES (5,  13, 'CASCO', DATE '2025-01-01', DATE '2025-12-31', 45000.000);
INSERT INTO Asigurari_Vehicule VALUES (6,  10, 'RCA',   DATE '2025-01-01', DATE '2025-12-31', 6000.000);
INSERT INTO Asigurari_Vehicule VALUES (7,  15, 'CASCO', DATE '2025-01-01', DATE '2025-12-31', 40000.000);
INSERT INTO Asigurari_Vehicule VALUES (8,  2,  'RCA',   DATE '2025-01-01', DATE '2025-12-31', 9000.000);
INSERT INTO Asigurari_Vehicule VALUES (9,  4,  'CASCO', DATE '2025-01-01', DATE '2026-12-31', 50000.000);
INSERT INTO Asigurari_Vehicule VALUES (10, 12, 'CASCO', DATE '2025-01-01', DATE '2026-12-31', 28000.000);

-- Istoric_inchirieri (id, client, vehicle, start, end, status)
INSERT INTO Istoric_inchirieri VALUES (1,  1,  1,  DATE '2025-01-10', DATE '2025-01-15', 'Finalizat');
INSERT INTO Istoric_inchirieri VALUES (2,  2,  3,  DATE '2025-02-01', DATE '2025-02-05', 'Finalizat');
INSERT INTO Istoric_inchirieri VALUES (3,  3,  5,  DATE '2025-02-14', DATE '2025-02-20', 'Finalizat');
INSERT INTO Istoric_inchirieri VALUES (4,  4,  2,  DATE '2025-03-03', DATE '2025-03-07', 'Finalizat');
INSERT INTO Istoric_inchirieri VALUES (5,  5,  8,  DATE '2025-04-12', DATE '2025-04-19', 'Finalizat');
INSERT INTO Istoric_inchirieri VALUES (6,  6,  13, DATE '2025-05-20', DATE '2025-05-25', 'Finalizat');
INSERT INTO Istoric_inchirieri VALUES (7,  7,  10, DATE '2025-06-01', DATE '2025-06-04', 'Finalizat');
INSERT INTO Istoric_inchirieri VALUES (8,  8,  15, DATE '2025-07-15', DATE '2025-07-22', 'Finalizat');
INSERT INTO Istoric_inchirieri VALUES (9,  9,  6,  DATE '2025-09-02', DATE '2025-09-09', 'Finalizat');
INSERT INTO Istoric_inchirieri VALUES (10, 10, 11, DATE '2025-10-10', DATE '2025-10-14', 'Finalizat');
INSERT INTO Istoric_inchirieri VALUES (11, 5,  7,  DATE '2024-08-01', DATE '2024-08-05', 'Finalizat');
INSERT INTO Istoric_inchirieri VALUES (12, 7,  9,  DATE '2024-09-10', DATE '2024-09-12', 'Finalizat');

-- Stare_vehicul (id, vehicle, mileage, damage, notes, recorded on)
INSERT INTO Stare_vehicul VALUES (1,  1,  62000,  NULL,                    'Uzura normala',               DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (2,  2,  35000,  NULL,                    NULL,                          DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (3,  3,  48000,  'Zgarietura usa stanga', 'Necesita retus vopsea',       DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (4,  4,  8000,   NULL,                    NULL,                          DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (5,  5,  27000,  NULL,                    'Anvelope noi',                DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (6,  6,  54000,  NULL,                    NULL,                          DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (7,  7,  310000, 'Bara fata crapata',     'Revizie urgenta recomandata', DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (8,  8,  285000, NULL,                    NULL,                          DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (9,  9,  12000,  NULL,                    NULL,                          DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (10, 10, 18000,  NULL,                    'Lant schimbat',               DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (11, 11, 6000,   NULL,                    NULL,                          DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (12, 12, 22000,  NULL,                    NULL,                          DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (13, 13, 3000,   NULL,                    'Baterie 98%',                 DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (14, 14, 9500,   NULL,                    NULL,                          DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (15, 15, 15000,  NULL,                    NULL,                          DATE '2025-01-02');
INSERT INTO Stare_vehicul VALUES (16, 16, 41000,  NULL,                    NULL,                          DATE '2025-01-02');

-- Permise_auto (id, client, licence type, year obtained)
INSERT INTO Permise_auto VALUES (1,  1,  'B', 2010);
INSERT INTO Permise_auto VALUES (2,  2,  'B', 2015);
INSERT INTO Permise_auto VALUES (3,  3,  'B', 2008);
INSERT INTO Permise_auto VALUES (4,  4,  'B', 2018);
INSERT INTO Permise_auto VALUES (5,  5,  'C', 2012);
INSERT INTO Permise_auto VALUES (6,  6,  'B', 2020);
INSERT INTO Permise_auto VALUES (7,  7,  'A', 2016);
INSERT INTO Permise_auto VALUES (8,  8,  'B', 2014);
INSERT INTO Permise_auto VALUES (9,  9,  'B', 2011);
INSERT INTO Permise_auto VALUES (10, 10, 'B', 2019);

-- Feedback_clienti (id, contract, rating, comment, date)
INSERT INTO Feedback_clienti VALUES (1, 1, 5, 'Masina curata, proces rapid de predare',        DATE '2025-01-16');
INSERT INTO Feedback_clienti VALUES (2, 2, 4, 'Servicii bune, pret corect',                    DATE '2025-02-06');
INSERT INTO Feedback_clienti VALUES (3, 3, 3, 'Masina a avut nevoie de revizie',               DATE '2025-02-21');
INSERT INTO Feedback_clienti VALUES (4, 4, 5, 'Recomand',                                      DATE '2025-03-08');
INSERT INTO Feedback_clienti VALUES (5, 5, 2, 'Probleme la predare si penalizare neasteptata', DATE '2025-04-20');
INSERT INTO Feedback_clienti VALUES (6, 6, 4, 'Masina electrica excelenta',                    DATE '2025-05-26');
INSERT INTO Feedback_clienti VALUES (7, 7, 5, 'Experienta foarte buna',                        DATE '2025-06-05');
INSERT INTO Feedback_clienti VALUES (8, 8, 4, 'Totul in regula',                               DATE '2025-07-23');

COMMIT;
