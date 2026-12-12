--routine 21 - Dominic Maisano
--purpose: Cross-database join

USE master;
GO
IF DB_ID('EquipmentMaintenanceDB') IS NULL CREATE DATABASE EquipmentMaintenanceDB;
GO
USE EquipmentMaintenanceDB;
GO
CREATE TABLE MaintenanceRecords(MaintenanceID INT IDENTITY PRIMARY KEY,EquipmentID INT NOT NULL,MaintenanceDate DATE NOT NULL,MaintenanceDescription VARCHAR(200) NOT NULL,MaintenanceCost DECIMAL(10,2) NOT NULL CHECK(MaintenanceCost>=0));
INSERT INTO MaintenanceRecords(EquipmentID,MaintenanceDate,MaintenanceDescription,MaintenanceCost) VALUES (1,'2026-09-15','Routine inspection',50),(1,'2026-11-01','Motor repair',125),(3,'2026-10-01','Engine maintenance',85),(5,'2026-10-05','Blade replacement',45),(9,'2026-11-01','Lens cleaning',30),(15,'2026-11-15','Safety inspection',20);
SELECT * FROM MaintenanceRecords;
GO
USE EquipmentRentalDB;
GO
WITH RentalSummary AS (SELECT EquipmentID,COUNT(*) AS RentalCount FROM EquipmentRentalDB.dbo.RentalItems GROUP BY EquipmentID),MaintenanceSummary AS (SELECT EquipmentID,COUNT(*) AS MaintenanceCount,SUM(MaintenanceCost) AS TotalMaintenanceCost FROM EquipmentMaintenanceDB.dbo.MaintenanceRecords GROUP BY EquipmentID)
SELECT e.EquipmentName,r.RentalCount,m.MaintenanceCount,m.TotalMaintenanceCost FROM EquipmentRentalDB.dbo.Equipment e JOIN RentalSummary r ON e.EquipmentID=r.EquipmentID JOIN MaintenanceSummary m ON e.EquipmentID=m.EquipmentID ORDER BY e.EquipmentID;

