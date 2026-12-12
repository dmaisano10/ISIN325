--routine 13 - Dominic Maisano
--purpose: Create audit trigger

USE EquipmentRentalDB;
GO
CREATE TABLE EquipmentAudit(AuditID INT IDENTITY PRIMARY KEY,Operation VARCHAR(10) NOT NULL,EquipmentID INT NOT NULL,OldName VARCHAR(100),NewName VARCHAR(100),OldCategoryID INT,NewCategoryID INT,OldRate DECIMAL(10,2),NewRate DECIMAL(10,2),AuditTime DATETIME2 NOT NULL,LoginName SYSNAME NOT NULL);
GO
CREATE TRIGGER trg_EquipmentAudit ON Equipment AFTER INSERT,UPDATE,DELETE AS
BEGIN
 SET NOCOUNT ON;
 INSERT INTO EquipmentAudit(Operation,EquipmentID,OldName,NewName,OldCategoryID,NewCategoryID,OldRate,NewRate,AuditTime,LoginName)
 SELECT CASE WHEN d.EquipmentID IS NULL THEN 'INSERT' WHEN i.EquipmentID IS NULL THEN 'DELETE' ELSE 'UPDATE' END,COALESCE(i.EquipmentID,d.EquipmentID),d.EquipmentName,i.EquipmentName,d.CategoryID,i.CategoryID,d.DailyRate,i.DailyRate,SYSDATETIME(),ORIGINAL_LOGIN() FROM inserted i FULL OUTER JOIN deleted d ON i.EquipmentID=d.EquipmentID;
END;
GO
INSERT INTO Equipment(CategoryID,EquipmentName,DailyRate) VALUES(4,'Audit Test Drill',25),(4,'Audit Test Saw',40);
UPDATE Equipment SET DailyRate=DailyRate+5 WHERE EquipmentName IN ('Audit Test Drill','Audit Test Saw');
-- Cleanup: delete only the two synthetic test items.
DELETE FROM Equipment WHERE EquipmentName IN ('Audit Test Drill','Audit Test Saw');
SELECT * FROM EquipmentAudit ORDER BY AuditID;
SELECT Operation,COUNT(*) AS AuditRecords FROM EquipmentAudit GROUP BY Operation ORDER BY Operation;

