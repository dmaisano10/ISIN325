--routine 19 - Dominic Maisano
--purpose: Conditional branching

USE EquipmentRentalDB;
GO
CREATE OR ALTER PROCEDURE dbo.CheckCustomerStatus @CustomerID INT AS
BEGIN
 SET NOCOUNT ON;
 IF NOT EXISTS(SELECT 1 FROM Customers WHERE CustomerID=@CustomerID) SELECT 'Customer does not exist.' AS CustomerStatus;
 ELSE IF NOT EXISTS(SELECT 1 FROM Rentals WHERE CustomerID=@CustomerID) SELECT 'Customer exists but has no rentals.' AS CustomerStatus;
 ELSE SELECT 'Customer exists and has rental history.' AS CustomerStatus;
END;
GO
EXEC dbo.CheckCustomerStatus @CustomerID=999;
EXEC dbo.CheckCustomerStatus @CustomerID=11;
EXEC dbo.CheckCustomerStatus @CustomerID=1;

