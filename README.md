# Database Administration & SQL Portfolio

**Dominic Maisano**  
Ferris State University · ISIN 325 · Fall 2026  
Microsoft SQL Server · Transact-SQL · SQL Server Management Studio

I designed relational databases, wrote queries for business reports, and tested how SQL Server handles failed transactions and database recovery. This portfolio includes my SQL scripts, lab results, and proposed security policies.

## Featured project · Equipment rental database

[Project guide and 24 scripts](08-final-project/) · [Lab results and database diagram (Word)](08-final-project/Equipment_Rental_Results.docx)

How can a rental business change its daily rates without changing what a customer already agreed to pay? In my [five-table design](08-final-project/sql/Routine_01.sql), each rental item stores the agreed rate separately from the equipment’s current price. The [customer history procedure](08-final-project/sql/Routine_14.sql) uses that agreed rate to calculate charges.

I also [tested a failed rental](08-final-project/sql/Routine_22.sql) by passing an invalid equipment ID and comparing row counts before and after rollback. In a separate data integrity test, I generated 10,000 synthetic customers and 10,000 phone numbers. The lab results show that 9,500 customers had at least one number and every phone record referenced a valid customer.

## Table of contents

| # | Assignment | What to look for |
| --- | --- | --- |
| 01 | [Country database design (Word)](01-country-database-design/Country_Database_Design.docx) | Relational diagram and examples of how to correct violations of first, second, and third normal form |
| 02 | [SQL 1 (SQL)](02-sql-1/SQL_1.sql) | Country database queries, joins, functions, and data changes |
| 03 | [Backup and recovery (Word)](03-backup-recovery/Backup_and_Recovery.docx) | Recovery objectives, backup schedules, log restores, and integrity checks |
| 04 | [SQL 2 (PDF)](04-sql-2/SQL_2.pdf) | Query results, views, stored procedures, and indexes |
| 05 | [Database security policy (PDF)](05-security-policy/Database_Security_Policy.pdf) | Proposed access controls, network segmentation, auditing, and incident response |
| 06 | [Data dictionary and standards (PDF)](06-data-dictionary/Data_Dictionary_and_Standards.pdf) | Field definitions and operating standards for the eight-table Country database |
| 07 | [SQL 4 (PDF)](07-sql-4/SQL_4.pdf) | App and publisher relationships and cross-database insurance rate calculations |
| 08 | [Equipment rental final project](08-final-project/) | Database design, reporting, auditing, recovery, transaction handling, and test data |
