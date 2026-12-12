--routine 20 - Dominic Maisano
--purpose: Temporary table

USE EquipmentRentalDB;
GO
CREATE TABLE #CustomerCharges(CustomerID INT PRIMARY KEY,CustomerName VARCHAR(101),TotalCharges DECIMAL(12,2));
INSERT INTO #CustomerCharges SELECT c.CustomerID,CONCAT(c.FirstName,' ',c.LastName),CAST(COALESCE(SUM(ri.AgreedDailyRate * CASE WHEN DATEDIFF(DAY,r.StartDate,r.DueDate)<1 THEN 1 ELSE DATEDIFF(DAY,r.StartDate,r.DueDate) END),0) AS DECIMAL(12,2)) FROM Customers c LEFT JOIN Rentals r ON c.CustomerID=r.CustomerID LEFT JOIN RentalItems ri ON r.RentalID=ri.RentalID GROUP BY c.CustomerID,c.FirstName,c.LastName;
SELECT * FROM #CustomerCharges ORDER BY TotalCharges DESC;
SELECT CAST(AVG(TotalCharges) AS DECIMAL(12,2)) AS AverageCustomerCharges FROM #CustomerCharges;
SELECT * FROM #CustomerCharges WHERE TotalCharges>(SELECT AVG(TotalCharges) FROM #CustomerCharges) ORDER BY TotalCharges DESC;
DROP TABLE #CustomerCharges;

