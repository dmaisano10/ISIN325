--routine 6 - Dominic Maisano
--purpose: Identify repeat customers

USE EquipmentRentalDB;
GO
SELECT CONCAT(c.FirstName,' ',c.LastName) AS CustomerName,COUNT(DISTINCT r.RentalID) AS RentalCount,CAST(COALESCE(SUM(ri.AgreedDailyRate * CASE WHEN DATEDIFF(DAY,r.StartDate,r.DueDate)<1 THEN 1 ELSE DATEDIFF(DAY,r.StartDate,r.DueDate) END),0) AS DECIMAL(12,2)) AS TotalCharges
FROM Customers c INNER JOIN Rentals r ON c.CustomerID=r.CustomerID INNER JOIN RentalItems ri ON r.RentalID=ri.RentalID
GROUP BY c.CustomerID,c.FirstName,c.LastName
HAVING COUNT(DISTINCT r.RentalID)>=3
ORDER BY RentalCount DESC;
