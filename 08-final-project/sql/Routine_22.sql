--routine 22 - Dominic Maisano
--purpose: Transaction handling

USE EquipmentRentalDB;
GO
CREATE OR ALTER PROCEDURE dbo.CreateRentalTransaction @CustomerID INT,@EquipmentID INT AS
BEGIN
 SET NOCOUNT ON; SET XACT_ABORT ON;
 DECLARE @RentalID INT;
 BEGIN TRY
  BEGIN TRANSACTION;
  INSERT INTO Rentals(CustomerID,StartDate,DueDate,ReturnDate) VALUES(@CustomerID,'2026-12-11','2026-12-15',NULL);
  SET @RentalID=SCOPE_IDENTITY();
  INSERT INTO RentalItems(RentalID,EquipmentID,AgreedDailyRate) VALUES(@RentalID,15,25);
  INSERT INTO RentalItems(RentalID,EquipmentID,AgreedDailyRate) VALUES(@RentalID,@EquipmentID,30);
  COMMIT TRANSACTION;
  SELECT 'Transaction successful' AS Result,@RentalID AS RentalID;
 END TRY BEGIN CATCH
  IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
  THROW;
 END CATCH;
END;
GO
EXEC dbo.CreateRentalTransaction @CustomerID=3,@EquipmentID=16;
SELECT TOP (2) r.RentalID,r.CustomerID,e.EquipmentName,ri.AgreedDailyRate FROM Rentals r JOIN RentalItems ri ON r.RentalID=ri.RentalID JOIN Equipment e ON ri.EquipmentID=e.EquipmentID ORDER BY r.RentalID DESC,e.EquipmentID;
SELECT 'Before Failure' AS Stage,(SELECT COUNT(*) FROM Rentals) AS RentalCount,(SELECT COUNT(*) FROM RentalItems) AS RentalItemCount;
BEGIN TRY EXEC dbo.CreateRentalTransaction @CustomerID=3,@EquipmentID=99999; END TRY BEGIN CATCH SELECT 'Transaction failed and rolled back' AS Result,ERROR_MESSAGE() AS ErrorMessage; END CATCH;
SELECT 'After Failure' AS Stage,(SELECT COUNT(*) FROM Rentals) AS RentalCount,(SELECT COUNT(*) FROM RentalItems) AS RentalItemCount;

