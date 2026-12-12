--routine 1 - Dominic Maisano
--purpose: Create and populate database

USE master;
GO
IF DB_ID('EquipmentRentalDB') IS NULL CREATE DATABASE EquipmentRentalDB;
GO
USE EquipmentRentalDB;
GO
CREATE TABLE Customers(CustomerID INT IDENTITY PRIMARY KEY,FirstName VARCHAR(50) NOT NULL,LastName VARCHAR(50) NOT NULL,City VARCHAR(50) NOT NULL,State VARCHAR(50) NOT NULL);
CREATE TABLE EquipmentCategories(CategoryID INT IDENTITY PRIMARY KEY,CategoryName VARCHAR(100) NOT NULL UNIQUE);
CREATE TABLE Equipment(EquipmentID INT IDENTITY PRIMARY KEY,CategoryID INT NOT NULL REFERENCES EquipmentCategories(CategoryID),EquipmentName VARCHAR(100) NOT NULL,DailyRate DECIMAL(10,2) NOT NULL CHECK(DailyRate>0));
CREATE TABLE Rentals(RentalID INT IDENTITY PRIMARY KEY,CustomerID INT NOT NULL REFERENCES Customers(CustomerID),StartDate DATE NOT NULL,DueDate DATE NOT NULL,ReturnDate DATE NULL,CHECK(DueDate>=StartDate),CHECK(ReturnDate IS NULL OR ReturnDate>=StartDate));
CREATE TABLE RentalItems(RentalItemID INT IDENTITY PRIMARY KEY,RentalID INT NOT NULL REFERENCES Rentals(RentalID),EquipmentID INT NOT NULL REFERENCES Equipment(EquipmentID),AgreedDailyRate DECIMAL(10,2) NOT NULL CHECK(AgreedDailyRate>0),UNIQUE(RentalID,EquipmentID));
INSERT INTO Customers(FirstName,LastName,City,State) VALUES
('James','Smith','Novi','Michigan'),
('Michael','Johnson','Detroit','Michigan'),
('Sarah','Williams','Big Rapids','Michigan'),
('Emily','Brown','Grand Rapids','Michigan'),
('Daniel','Jones','Novi','Michigan'),
('David','Miller','Detroit','Michigan'),
('Jessica','Davis','Big Rapids','Michigan'),
('Matthew','Wilson','Grand Rapids','Michigan'),
('Ashley','Moore','Novi','Michigan'),
('Ryan','Taylor','Detroit','Michigan'),
('Olivia','Anderson','Big Rapids','Michigan'),
('Ethan','Thomas','Grand Rapids','Michigan');
INSERT INTO EquipmentCategories(CategoryName) VALUES ('Construction'),('Landscaping'),('Electronics'),('Power Tools');
INSERT INTO Equipment(CategoryID,EquipmentName,DailyRate) VALUES
(1,'Concrete Mixer',75),
(1,'Scaffolding Set',50),
(1,'Plate Compactor',85),
(1,'Jackhammer',65),
(2,'Lawn Mower',40),
(2,'Leaf Blower',25),
(2,'Hedge Trimmer',30),
(2,'Wood Chipper',90),
(3,'Projector',55),
(3,'Laptop',45),
(3,'Camera',60),
(3,'Portable Speaker',35),
(4,'Power Drill',20),
(4,'Circular Saw',35),
(4,'Angle Grinder',25),
(4,'Impact Wrench',30);
INSERT INTO Rentals(CustomerID,StartDate,DueDate,ReturnDate) VALUES
(1,'2026-09-01','2026-09-04','2026-09-04'),
(2,'2026-09-05','2026-09-08','2026-09-09'),
(3,'2026-09-10','2026-09-12','2026-09-12'),
(4,'2026-09-15','2026-09-18','2026-09-17'),
(5,'2026-09-20','2026-09-23','2026-09-23'),
(1,'2026-10-01','2026-10-05','2026-10-05'),
(2,'2026-10-06','2026-10-09','2026-10-10'),
(6,'2026-10-11','2026-10-14','2026-10-14'),
(7,'2026-10-15','2026-10-18','2026-10-18'),
(8,'2026-10-20','2026-10-23','2026-10-23'),
(1,'2026-11-01','2026-11-04','2026-11-04'),
(2,'2026-11-05','2026-11-08','2026-11-08'),
(3,'2026-11-10','2026-11-13','2026-11-15'),
(9,'2026-11-15','2026-11-18','2026-11-18'),
(10,'2026-11-20','2026-11-23','2026-11-23'),
(1,'2026-11-28','2026-12-02','2026-12-02'),
(4,'2026-12-03','2026-12-06',NULL),
(5,'2026-12-05','2026-12-09',NULL),
(6,'2026-12-09','2026-12-15',NULL),
(7,'2026-12-10','2026-12-10','2026-12-10');
INSERT INTO RentalItems(RentalID,EquipmentID,AgreedDailyRate) VALUES
(1,1,75),
(1,13,20),
(2,2,50),
(2,14,35),
(3,5,40),
(3,6,25),
(4,9,55),
(4,10,45),
(5,3,85),
(5,4,65),
(6,7,30),
(6,8,90),
(7,11,60),
(7,12,35),
(8,1,75),
(8,3,85),
(9,5,40),
(9,7,30),
(10,9,55),
(10,11,60),
(11,2,50),
(11,13,20),
(12,4,65),
(12,14,35),
(13,6,25),
(13,8,90),
(14,10,45),
(14,12,35),
(15,1,75),
(15,5,40),
(16,3,85),
(17,4,65),
(18,7,30),
(19,9,55),
(20,13,20);
SELECT 'Customers' AS TableName, COUNT(*) AS RecordCount FROM Customers
UNION ALL
SELECT 'EquipmentCategories' AS TableName, COUNT(*) AS RecordCount FROM EquipmentCategories
UNION ALL
SELECT 'Equipment' AS TableName, COUNT(*) AS RecordCount FROM Equipment
UNION ALL
SELECT 'Rentals' AS TableName, COUNT(*) AS RecordCount FROM Rentals
UNION ALL
SELECT 'RentalItems' AS TableName, COUNT(*) AS RecordCount FROM RentalItems;
SELECT COUNT(DISTINCT City) AS UniqueCities FROM Customers;
BEGIN TRY INSERT INTO Equipment(CategoryID,EquipmentName,DailyRate) VALUES(1,'Invalid Equipment',-25); END TRY BEGIN CATCH SELECT 'Test 1: Negative Rate' AS TestName,ERROR_MESSAGE() AS RejectionReason; END CATCH;
GO
BEGIN TRY INSERT INTO Rentals(CustomerID,StartDate,DueDate,ReturnDate) VALUES(1,'2026-12-15','2026-12-10',NULL); END TRY BEGIN CATCH SELECT 'Test 2: Invalid Due Date' AS TestName,ERROR_MESSAGE() AS RejectionReason; END CATCH;

