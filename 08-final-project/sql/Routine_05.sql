--routine 5 - Dominic Maisano
--purpose: Report overdue rentals

USE EquipmentRentalDB;
GO
DECLARE @ReferenceDate DATE='2026-12-11';
SELECT CONCAT(c.FirstName,' ',c.LastName) AS CustomerName,e.EquipmentName,r.DueDate,DATEDIFF(DAY,r.DueDate,@ReferenceDate) AS DaysOverdue FROM Rentals r JOIN Customers c ON r.CustomerID=c.CustomerID JOIN RentalItems ri ON r.RentalID=ri.RentalID JOIN Equipment e ON ri.EquipmentID=e.EquipmentID WHERE r.ReturnDate IS NULL AND r.DueDate<@ReferenceDate ORDER BY DaysOverdue DESC;
