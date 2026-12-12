--routine 24 - Dominic Maisano
--purpose: Create related phone records

USE EquipmentRentalDB;
GO
CREATE TABLE dbo.CustomerPhones(PhoneID INT IDENTITY PRIMARY KEY,CustomerID INT NOT NULL REFERENCES dbo.SyntheticCustomers(CustomerID),PhoneNumber VARCHAR(20) NOT NULL UNIQUE,PhoneType VARCHAR(20) NOT NULL);
INSERT INTO dbo.CustomerPhones(CustomerID,PhoneNumber,PhoneType) SELECT CustomerID,CONCAT('000-100-',RIGHT('0000'+CAST(CustomerID AS VARCHAR(10)),4)),'Primary' FROM dbo.SyntheticCustomers WHERE CustomerID<=9500;
INSERT INTO dbo.CustomerPhones(CustomerID,PhoneNumber,PhoneType) SELECT CustomerID,CONCAT('000-200-',RIGHT('0000'+CAST(CustomerID AS VARCHAR(10)),4)),'Secondary' FROM dbo.SyntheticCustomers WHERE CustomerID<=500;
SELECT (SELECT COUNT(*) FROM dbo.SyntheticCustomers) AS TotalCustomers,COUNT(DISTINCT CustomerID) AS CustomersWithPhones,CAST(COUNT(DISTINCT CustomerID)*100.0/(SELECT COUNT(*) FROM dbo.SyntheticCustomers) AS DECIMAL(5,2)) AS CoveragePercentage FROM dbo.CustomerPhones;
SELECT COUNT(*) AS TotalPhoneRecords,COUNT(DISTINCT PhoneNumber) AS UniquePhoneNumbers FROM dbo.CustomerPhones;
SELECT COUNT(*) AS OrphanPhoneRecords FROM dbo.CustomerPhones p LEFT JOIN dbo.SyntheticCustomers c ON p.CustomerID=c.CustomerID WHERE c.CustomerID IS NULL;
SELECT COUNT(*) AS CustomersWithMultiplePhones FROM (SELECT CustomerID FROM dbo.CustomerPhones GROUP BY CustomerID HAVING COUNT(*)>1) AS MultiplePhones;
SELECT TOP (10) c.CustomerID,c.FirstName,c.LastName,p.PhoneNumber,p.PhoneType FROM dbo.SyntheticCustomers c JOIN dbo.CustomerPhones p ON c.CustomerID=p.CustomerID ORDER BY c.CustomerID,p.PhoneID;

