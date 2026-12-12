--routine 3 - Dominic Maisano
--purpose: Equipment never rented

USE EquipmentRentalDB;
GO
SELECT e.EquipmentName,ec.CategoryName,e.DailyRate FROM Equipment e JOIN EquipmentCategories ec ON e.CategoryID=ec.CategoryID WHERE NOT EXISTS(SELECT 1 FROM RentalItems ri WHERE ri.EquipmentID=e.EquipmentID) ORDER BY e.EquipmentName;
