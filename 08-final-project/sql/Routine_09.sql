--routine 9 - Dominic Maisano
--purpose: Monthly rental summary

USE EquipmentRentalDB;
GO
SELECT YEAR(r.StartDate) AS RentalYear,MONTH(r.StartDate) AS RentalMonth,COUNT(DISTINCT r.RentalID) AS RentalCount,CAST(SUM(ri.AgreedDailyRate * CASE WHEN DATEDIFF(DAY,r.StartDate,r.DueDate)<1 THEN 1 ELSE DATEDIFF(DAY,r.StartDate,r.DueDate) END) AS DECIMAL(12,2)) AS TotalCharges FROM Rentals r JOIN RentalItems ri ON r.RentalID=ri.RentalID GROUP BY YEAR(r.StartDate),MONTH(r.StartDate) ORDER BY RentalYear,RentalMonth;
