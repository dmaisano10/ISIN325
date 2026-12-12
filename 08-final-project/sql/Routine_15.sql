--routine 15 - Dominic Maisano
--purpose: Back up database

USE master;
GO
DECLARE @BackupPath NVARCHAR(4000)=CONVERT(NVARCHAR(4000),SERVERPROPERTY('InstanceDefaultBackupPath'));
IF RIGHT(@BackupPath,1)<>'\' SET @BackupPath=@BackupPath+'\';
SET @BackupPath=@BackupPath+'EquipmentRentalDB_Full.bak';
SELECT @BackupPath AS BackupLocation;
BACKUP DATABASE EquipmentRentalDB TO DISK=@BackupPath WITH COPY_ONLY,CHECKSUM,STATS=10;
RESTORE VERIFYONLY FROM DISK=@BackupPath WITH CHECKSUM;

