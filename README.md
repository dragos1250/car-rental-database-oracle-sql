<h1 align="center">🚗 Car Rental Database 🚗</h1>

A relational database for a car rental company, written in **Oracle SQL / PL/SQL**. It was built as a Databases course project at the Bucharest University of Economic Studies (ASE).

The database manages vehicles and their categories, customers and employees, rental contracts, payments, penalties, insurance, maintenance, vehicle condition, rental history, licences and customer feedback.

## Schema

14 tables and 14 foreign-key relationships (see [`docs/er-diagram.png`](docs/er-diagram.png) for the original diagram).

| Area | Tables |
| --- | --- |
| Fleet | `Categorii_Vehicule`, `Vehicule`, `Stare_vehicul`, `Revizii_auto`, `Asigurari_Vehicule` |
| People | `Persoane_Clienti`, `Personal_Angajati`, `Permise_auto` |
| Rentals | `Contract_de_inchiriere`, `Istoric_inchirieri`, `Penalizari_contract`, `Feedback_clienti` |
| Payments | `Plati`, `Plati_Istoric` |

![ER diagram](docs/er-diagram.png)

## What the scripts cover

| Script | Content |
| --- | --- |
| `sql/01_schema.sql` | `CREATE TABLE` for all 14 tables, with primary and foreign keys |
| `sql/02_seed_data.sql` | Sample data (fictional) |
| `sql/03_alter_tables.sql` | `ALTER TABLE`: add, modify, rename and drop columns, `NOT NULL`, `CHECK` |
| `sql/04_updates.sql` | `UPDATE` examples, including subqueries and date ranges |
| `sql/05_queries.sql` | 20 queries: joins, subqueries, `GROUP BY` / `HAVING`, `UNION` / `INTERSECT` / `MINUS`, `CASE`, `DECODE`, `NVL` |
| `sql/06_database_objects.sql` | View, index, synonym, sequence and a PL/SQL trigger |
| `sql/07_drop_and_flashback_demo.sql` | `DROP TABLE` and `FLASHBACK TABLE` |

## How to run

1. Connect to an Oracle database (12c or newer, for `FETCH FIRST`), for example with SQL Developer or SQL*Plus.
2. Run the scripts in order, from `01_schema.sql` to `07_drop_and_flashback_demo.sql`.

Scripts 02 and 04 use `SYSDATE`, so a few results depend on the day you run them. Two contracts in the sample data are active "today", so the queries that use the current date return rows.

## Notes

- All data is fictional. CNP values and phone numbers are fake.
- Table and column names are in Romanian, as in the original project; comments are in English.
