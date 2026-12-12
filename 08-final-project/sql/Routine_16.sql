--routine 16 - Dominic Maisano
--purpose: Restore database

USE master;
GO
DECLARE @BackupPath NVARCHAR(4000)=CONVERT(NVARCHAR(4000),SERVERPROPERTY('InstanceDefaultBackupPath'));
IF RIGHT(@BackupPath,1)<>'\' SET @BackupPath=@BackupPath+'\';
SET @BackupPath=@BackupPath+'EquipmentRentalDB_Full.bak';
DECLARE @DataPath NVARCHAR(4000)=CONVERT(NVARCHAR(4000),SERVERPROPERTY('InstanceDefaultDataPath'));
DECLARE @LogPath NVARCHAR(4000)=CONVERT(NVARCHAR(4000),SERVERPROPERTY('InstanceDefaultLogPath'));
IF RIGHT(@DataPath,1)<>'' SET @DataPath=@DataPath+'';
IF RIGHT(@LogPath,1)<>'' SET @LogPath=@LogPath+'';
SET @DataPath=@DataPath+'EquipmentRentalDB_Restored.mdf';
SET @LogPath=@LogPath+'EquipmentRentalDB_Restored_log.ldf';
SELECT @BackupPath AS BackupLocation,@DataPath AS RestoredDataFile,@LogPath AS RestoredLogFile;
IF DB_ID('EquipmentRentalDB_Restored') IS NULL
RESTORE DATABASE EquipmentRentalDB_Restored FROM DISK=@BackupPath WITH FILE=1,MOVE 'EquipmentRentalDB' TO @DataPath,MOVE 'EquipmentRentalDB_log' TO @LogPath,RECOVERY,CHECKSUM,STATS=10;
GO
USE EquipmentRentalDB_Restored;
GO
SELECT name,state_desc FROM sys.databases WHERE name IN ('EquipmentRentalDB','EquipmentRentalDB_Restored');
SELECT 'Customers' AS TableName, COUNT(*) AS RecordCount FROM Customers
UNION ALL
SELECT 'EquipmentCategories' AS TableName, COUNT(*) AS RecordCount FROM EquipmentCategories
UNION ALL
SELECT 'Equipment' AS TableName, COUNT(*) AS RecordCount FROM Equipment
UNION ALL
SELECT 'Rentals' AS TableName, COUNT(*) AS RecordCount FROM Rentals
UNION ALL
SELECT 'RentalItems' AS TableName, COUNT(*) AS RecordCount FROM RentalItems
UNION ALL SELECT 'EquipmentAudit',COUNT(*) FROM EquipmentAudit;
SELECT TOP (5) * FROM Customers ORDER BY CustomerID;
