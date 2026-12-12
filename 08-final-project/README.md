# Equipment rental database

[Portfolio](../README.md) · [Results and diagrams (Word)](Equipment_Rental_Results.docx) · [SQL source](sql/)

## Data model

Each customer can have several rentals. Each rental can include several pieces of equipment. The rental item records the price agreed at checkout, and a unique constraint prevents the same piece of equipment from appearing twice on one rental.

```mermaid
erDiagram
    Customers ||--o{ Rentals : places
    Rentals ||--o{ RentalItems : includes
    Equipment ||--o{ RentalItems : appears_in
    EquipmentCategories ||--o{ Equipment : classifies
```

## Running the lab

Use SQL Server Management Studio on an isolated SQL Server instance. Start with routine 01 on a fresh instance, then run individual scripts in order. Several scripts create objects or change data and will fail or change results if repeated.

- Skip 12 unless you have a second test connection. It ends the selected session and requires a verified session ID.
- Run 15 before 16. Check backup permissions, file names, and trailing directory separators before restoring to `EquipmentRentalDB_Restored`.
- Routine 21 creates a separate maintenance database. Routine 22 intentionally tests a foreign key failure. Run 23 before 24 to populate the synthetic customer records.

## Script index

### Schema and reporting

- [01 · Create and populate database](sql/Routine_01.sql)
- [02 · Summarize rentals by customer](sql/Routine_02.sql)
- [03 · Equipment never rented](sql/Routine_03.sql)
- [04 · Summarize equipment categories](sql/Routine_04.sql)
- [05 · Report overdue rentals](sql/Routine_05.sql)
- [06 · Identify repeat customers](sql/Routine_06.sql)

### Data changes and revenue reports

- [07 · Insert category, equipment and rental](sql/Routine_07.sql)
- [08 · Update current rental rates](sql/Routine_08.sql)
- [09 · Monthly rental summary](sql/Routine_09.sql)
- [10 · Highest-earning equipment](sql/Routine_10.sql)

### Sessions, auditing, and procedures

- [11 · Display active user sessions](sql/Routine_11.sql)
- [12 · Terminate a lab connection](sql/Routine_12.sql)
- [13 · Create audit trigger](sql/Routine_13.sql)
- [14 · Parameterized stored procedure](sql/Routine_14.sql)

### Recovery and access control

- [15 · Back up database](sql/Routine_15.sql)
- [16 · Restore database](sql/Routine_16.sql)
- [17 · Restricted database access](sql/Routine_17.sql)

### Conditional logic and transactions

- [18 · Classify rentals with CASE](sql/Routine_18.sql)
- [19 · Conditional branching](sql/Routine_19.sql)
- [20 · Temporary table](sql/Routine_20.sql)
- [21 · Cross-database join](sql/Routine_21.sql)
- [22 · Transaction handling](sql/Routine_22.sql)

### Synthetic data and validation

- [23 · Generate synthetic customers](sql/Routine_23.sql)
- [24 · Create related phone records](sql/Routine_24.sql)
