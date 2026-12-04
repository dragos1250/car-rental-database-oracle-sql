-- =====================================================================
-- 03 - Altering table structure and integrity constraints
-- =====================================================================

-- 1. Add a new column
ALTER TABLE Vehicule
ADD Culoare VARCHAR2(20);

-- 2. Change a column's data type (phone numbers up to 20 characters)
ALTER TABLE Persoane_Clienti
MODIFY Telefon VARCHAR2(20);

-- 3. Rename a column
ALTER TABLE Persoane_Clienti
RENAME COLUMN Poza_permis TO Imagine_permis;

-- 4. Make a column mandatory (NOT NULL)
ALTER TABLE Categorii_Vehicule
MODIFY Nume_categorie VARCHAR2(50) NOT NULL;

-- 5. Add a CHECK constraint (rating between 1 and 5)
ALTER TABLE Feedback_clienti
ADD CONSTRAINT chk_rating CHECK (Rating BETWEEN 1 AND 5);

-- 6. Drop a column that is no longer needed
ALTER TABLE Persoane_Clienti
DROP COLUMN Imagine_permis;
