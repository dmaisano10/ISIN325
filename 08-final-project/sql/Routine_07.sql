--routine 7 - Dominic Maisano
--purpose: Insert category, equipment and rental

USE EquipmentRentalDB;
GO
DECLARE @CategoryID INT,@RentalID INT;
INSERT INTO EquipmentCategories(CategoryName) VALUES('Outdoor Recreation');
SET @CategoryID=SCOPE_IDENTITY();
INSERT INTO Equipment(CategoryID,EquipmentName,DailyRate) VALUES(@CategoryID,'Camping Tent',45),(@CategoryID,'Kayak',60);
INSERT INTO Rentals(CustomerID,StartDate,DueDate,ReturnDate) VALUES(1,'2026-12-11','2026-12-14',NULL);
SET @RentalID=SCOPE_IDENTITY();
INSERT INTO RentalItems(RentalID,EquipmentID,AgreedDailyRate) SELECT @RentalID,EquipmentID,DailyRate FROM Equipment WHERE CategoryID=@CategoryID;
SELECT r.RentalID,CONCAT(c.FirstName,' ',c.LastName) AS CustomerName,ec.CategoryName,e.EquipmentName,ri.AgreedDailyRate,r.StartDate,r.DueDate FROM Rentals r JOIN Customers c ON r.CustomerID=c.CustomerID JOIN RentalItems ri ON r.RentalID=ri.RentalID JOIN Equipment e ON ri.EquipmentID=e.EquipmentID JOIN EquipmentCategories ec ON e.CategoryID=ec.CategoryID WHERE r.RentalID=@RentalID;

