--routine 23 - Dominic Maisano
--purpose: Generate synthetic customers

USE EquipmentRentalDB;
GO
CREATE TABLE dbo.SyntheticCustomers(CustomerID INT PRIMARY KEY,FirstName VARCHAR(50) NOT NULL,LastName VARCHAR(50) NOT NULL,StreetAddress VARCHAR(100) NOT NULL,City VARCHAR(50) NOT NULL,State VARCHAR(50) NOT NULL,Country VARCHAR(50) NOT NULL,UNIQUE(FirstName,LastName));
WITH Digits AS (SELECT n FROM (VALUES(0),(1),(2),(3),(4),(5),(6),(7),(8),(9)) d(n)),Numbers AS (SELECT 1+a.n+b.n*10+c.n*100+d.n*1000 AS Num FROM Digits a CROSS JOIN Digits b CROSS JOIN Digits c CROSS JOIN Digits d)
INSERT INTO dbo.SyntheticCustomers SELECT Num,CONCAT('Customer',Num),CASE WHEN Num<=200 THEN 'Smith' WHEN Num<=400 THEN 'Johnson' WHEN Num<=600 THEN 'Williams' WHEN Num<=800 THEN 'Brown' WHEN Num<=1000 THEN 'Jones' ELSE CONCAT('Surname',Num) END,CONCAT(Num,' Synthetic Test Street'),CASE Num%4 WHEN 0 THEN 'Novi' WHEN 1 THEN 'Detroit' WHEN 2 THEN 'Big Rapids' ELSE 'Grand Rapids' END,'Michigan','United States' FROM Numbers;
SELECT COUNT(*) AS TotalCustomers FROM dbo.SyntheticCustomers;
SELECT COUNT(*) AS TotalNames,COUNT(DISTINCT CONCAT(FirstName,' ',LastName)) AS UniqueFullNames FROM dbo.SyntheticCustomers;
SELECT LastName,COUNT(*) AS SurnameFrequency FROM dbo.SyntheticCustomers GROUP BY LastName HAVING COUNT(*) BETWEEN 100 AND 249 ORDER BY LastName;
SELECT TOP (10) * FROM dbo.SyntheticCustomers ORDER BY CustomerID;

