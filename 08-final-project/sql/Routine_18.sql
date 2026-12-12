--routine 18 - Dominic Maisano
--purpose: Classify rentals with CASE

USE EquipmentRentalDB;
GO
DECLARE @ReferenceDate DATE='2026-12-11';
SELECT r.RentalID,CONCAT(c.FirstName,' ',c.LastName) AS CustomerName,r.StartDate,r.DueDate,r.ReturnDate,CASE WHEN r.ReturnDate IS NULL AND r.DueDate<@ReferenceDate THEN 'Overdue' WHEN r.ReturnDate IS NULL THEN 'Open' WHEN r.ReturnDate<=r.DueDate THEN 'Returned on Time' ELSE 'Returned Late' END AS RentalStatus FROM Rentals r JOIN Customers c ON r.CustomerID=c.CustomerID ORDER BY r.RentalID;
