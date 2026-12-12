--routine 10 - Dominic Maisano
--purpose: Highest-earning equipment

USE EquipmentRentalDB;
GO
SELECT TOP (3) e.EquipmentName,ec.CategoryName,COUNT(ri.RentalItemID) AS RentalAppearances,CAST(SUM(ri.AgreedDailyRate * CASE WHEN DATEDIFF(DAY,r.StartDate,r.DueDate)<1 THEN 1 ELSE DATEDIFF(DAY,r.StartDate,r.DueDate) END) AS DECIMAL(12,2)) AS TotalCharges FROM Equipment e JOIN EquipmentCategories ec ON e.CategoryID=ec.CategoryID JOIN RentalItems ri ON e.EquipmentID=ri.EquipmentID JOIN Rentals r ON ri.RentalID=r.RentalID GROUP BY e.EquipmentID,e.EquipmentName,ec.CategoryName ORDER BY TotalCharges DESC,e.EquipmentID;
