--routine 14 - Dominic Maisano
--purpose: Parameterized stored procedure

USE EquipmentRentalDB;
GO
CREATE OR ALTER PROCEDURE dbo.GetCustomerRentalHistory @CustomerID INT AS
BEGIN
 SET NOCOUNT ON;
 IF NOT EXISTS(SELECT 1 FROM Customers WHERE CustomerID=@CustomerID)
 BEGIN SELECT 'Customer does not exist.' AS Message; RETURN; END;
 SELECT r.RentalID,CONCAT(c.FirstName,' ',c.LastName) AS CustomerName,e.EquipmentName,r.StartDate,r.DueDate,r.ReturnDate,ri.AgreedDailyRate,CAST(ri.AgreedDailyRate * CASE WHEN DATEDIFF(DAY,r.StartDate,r.DueDate)<1 THEN 1 ELSE DATEDIFF(DAY,r.StartDate,r.DueDate) END AS DECIMAL(12,2)) AS TotalCharge FROM Customers c JOIN Rentals r ON c.CustomerID=r.CustomerID JOIN RentalItems ri ON r.RentalID=ri.RentalID JOIN Equipment e ON ri.EquipmentID=e.EquipmentID WHERE c.CustomerID=@CustomerID ORDER BY r.StartDate,r.RentalID,e.EquipmentID;
END;
GO
EXEC dbo.GetCustomerRentalHistory @CustomerID=1;
EXEC dbo.GetCustomerRentalHistory @CustomerID=999;

