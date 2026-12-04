-- =====================================================================
-- Car Rental Database (Oracle SQL)
-- 01 - Schema: creates the 14 tables
-- Run order: 01_schema -> 02_seed_data -> 03 ... -> 07
-- =====================================================================

-- Vehicle categories (SUV, Sedan, ...)
CREATE TABLE Categorii_Vehicule (
    id_categorie   INTEGER PRIMARY KEY,
    Nume_categorie VARCHAR2(50),
    Descriere      CLOB
);

-- Vehicles available for rent
CREATE TABLE Vehicule (
    id_vehicul    INTEGER PRIMARY KEY,
    id_categorie  INTEGER REFERENCES Categorii_Vehicule(id_categorie),
    Marca         VARCHAR2(25),
    Model         VARCHAR2(25),
    An_fabricatie INTEGER,
    Pret_pe_zi    DECIMAL(10,2)
);

-- Customers
CREATE TABLE Persoane_Clienti (
    id_client   INTEGER PRIMARY KEY,
    Nume        VARCHAR2(50),
    Prenume     VARCHAR2(50),
    Poza_permis BLOB,
    Telefon     VARCHAR2(15)
);

-- Employees
CREATE TABLE Personal_Angajati (
    id_angajat    INTEGER PRIMARY KEY,
    Nume          VARCHAR2(50),
    Prenume       VARCHAR2(50),
    CNP           VARCHAR2(13),
    Functie       VARCHAR2(50),
    Data_angajare DATE,
    Email         VARCHAR2(100),
    Telefon       VARCHAR2(20),
    Adresa        VARCHAR2(255),
    Salariu       DECIMAL(10,2),
    Comision      DECIMAL(10,2) DEFAULT 0
);

-- Rental contracts
CREATE TABLE Contract_de_inchiriere (
    id_contract    INTEGER PRIMARY KEY,
    id_angajat     INTEGER REFERENCES Personal_Angajati(id_angajat),
    id_client      INTEGER REFERENCES Persoane_Clienti(id_client),
    id_vehicul     INTEGER REFERENCES Vehicule(id_vehicul),
    data_inceput   DATE,
    data_incheiere DATE
);

-- Payments for rental contracts
CREATE TABLE Plati (
    id_plata    INTEGER PRIMARY KEY,
    id_contract INTEGER REFERENCES Contract_de_inchiriere(id_contract),
    Suma        DECIMAL(10,2),
    Data_platii DATE
);

-- Vehicle maintenance
CREATE TABLE Revizii_auto (
    id_revizie   INTEGER PRIMARY KEY,
    id_vehicul   INTEGER REFERENCES Vehicule(id_vehicul),
    Data_Revizie DATE,
    Descriere    CLOB,
    Cost_revizie DECIMAL(10,2)
);

-- Penalties charged to a contract
CREATE TABLE Penalizari_contract (
    id_penalizari INTEGER PRIMARY KEY,
    id_contract   INTEGER REFERENCES Contract_de_inchiriere(id_contract),
    Motiv         VARCHAR2(30),
    Suma_de_plata DECIMAL(10,2)
);

-- Vehicle insurance policies
CREATE TABLE Asigurari_Vehicule (
    id_asigurare   INTEGER PRIMARY KEY,
    id_vehicul     INTEGER REFERENCES Vehicule(id_vehicul),
    Tip_asigurare  VARCHAR2(50),
    Data_incepere  DATE,
    Data_incheiere DATE,
    Suma_asigurata DECIMAL(10,3)
);

-- Rental history
CREATE TABLE Istoric_inchirieri (
    id_istoric        INTEGER PRIMARY KEY,
    id_client         INTEGER REFERENCES Persoane_Clienti(id_client),
    id_vehicul        INTEGER REFERENCES Vehicule(id_vehicul),
    data_inceput      DATE,
    data_sfarsit      DATE,
    status_inchiriere VARCHAR2(50)
);

-- Payment method history
CREATE TABLE Plati_Istoric (
    id_plata_istoric INTEGER PRIMARY KEY,
    id_plata         INTEGER REFERENCES Plati(id_plata),
    Mod_plata        VARCHAR2(50)
);

-- Vehicle condition (mileage, damage, notes)
CREATE TABLE Stare_vehicul (
    id_stare          INTEGER PRIMARY KEY,
    id_vehicul        INTEGER REFERENCES Vehicule(id_vehicul),
    Kilometraj        INTEGER,
    Daune             CLOB,
    Alte_observatii   CLOB,
    Data_inregistrare DATE
);

-- Customer driving licences
CREATE TABLE Permise_auto (
    id_permis      INTEGER PRIMARY KEY,
    id_client      INTEGER REFERENCES Persoane_Clienti(id_client),
    Tip_permis     VARCHAR2(10),
    Data_dobandire INTEGER            -- year the licence was obtained
);

-- Customer feedback (rating limited to 1-5 in 03_alter_tables.sql)
CREATE TABLE Feedback_clienti (
    id_feedback   INTEGER PRIMARY KEY,
    id_contract   INTEGER REFERENCES Contract_de_inchiriere(id_contract),
    Rating        INTEGER,
    Comentarii    CLOB,
    Data_feedback DATE
);
