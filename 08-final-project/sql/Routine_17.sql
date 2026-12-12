--routine 17 - Dominic Maisano
--purpose: Restricted database access

USE EquipmentRentalDB;
GO
CREATE OR ALTER VIEW dbo.RentalReportingView AS SELECT r.RentalID,CONCAT(c.FirstName,' ',c.LastName) AS CustomerName,e.EquipmentName,r.StartDate,r.DueDate,ri.AgreedDailyRate FROM dbo.Rentals r JOIN dbo.Customers c ON r.CustomerID=c.CustomerID JOIN dbo.RentalItems ri ON r.RentalID=ri.RentalID JOIN dbo.Equipment e ON ri.EquipmentID=e.EquipmentID;
GO
CREATE USER RentalReportUser WITHOUT LOGIN;
CREATE ROLE RentalReportRole;
ALTER ROLE RentalReportRole ADD MEMBER RentalReportUser;
GRANT SELECT ON dbo.RentalReportingView TO RentalReportRole;
DENY INSERT,UPDATE,DELETE ON SCHEMA::dbo TO RentalReportRole;
GO
EXECUTE AS USER='RentalReportUser';
SELECT USER_NAME() AS CurrentDatabaseUser;
SELECT TOP (5) * FROM dbo.RentalReportingView ORDER BY RentalID,EquipmentName;
BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.Equipment SET DailyRate=1 WHERE EquipmentID=1;
 ROLLBACK TRANSACTION;
 SELECT 'Unexpected: Update was permitted.' AS TestResult;
END TRY BEGIN CATCH
 IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
 SELECT 'Modification denied' AS TestResult,ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
REVERT;
SELECT USER_NAME() AS RestoredDatabaseUser;

