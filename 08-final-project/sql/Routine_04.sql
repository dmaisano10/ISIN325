--routine 4 - Dominic Maisano
--purpose: Summarize equipment categories

USE EquipmentRentalDB;
GO
SELECT ec.CategoryName,COUNT(e.EquipmentID) AS EquipmentCount,CAST(AVG(e.DailyRate) AS DECIMAL(10,2)) AS AverageDailyRate FROM EquipmentCategories ec LEFT JOIN Equipment e ON ec.CategoryID=e.CategoryID GROUP BY ec.CategoryID,ec.CategoryName ORDER BY AverageDailyRate DESC;
