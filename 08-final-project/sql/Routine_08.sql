--routine 8 - Dominic Maisano
--purpose: Update current rental rates

USE EquipmentRentalDB;
GO
SELECT 'Before Update' AS Stage,e.EquipmentName,e.DailyRate,ri.RentalID,ri.AgreedDailyRate FROM Equipment e JOIN EquipmentCategories ec ON e.CategoryID=ec.CategoryID LEFT JOIN RentalItems ri ON e.EquipmentID=ri.EquipmentID WHERE ec.CategoryName='Construction' ORDER BY e.EquipmentID,ri.RentalID;
UPDATE e SET DailyRate=e.DailyRate*1.08 FROM Equipment e JOIN EquipmentCategories ec ON e.CategoryID=ec.CategoryID WHERE ec.CategoryName='Construction';
SELECT 'After Update' AS Stage,e.EquipmentName,e.DailyRate,ri.RentalID,ri.AgreedDailyRate FROM Equipment e JOIN EquipmentCategories ec ON e.CategoryID=ec.CategoryID LEFT JOIN RentalItems ri ON e.EquipmentID=ri.EquipmentID WHERE ec.CategoryName='Construction' ORDER BY e.EquipmentID,ri.RentalID;

