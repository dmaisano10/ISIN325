Script 1

-- Display the count of the number of rows in the Country table.

Select CountryCount=count(*) from Country


Script 2

-- Delete a specified record in the Continent table and prove that it is deleted. (before and after)

Select * from Continent
Delete from Continent
Where ContinentID = 8
Select * from Continent


Script 3

-- Two table implied join qualified with a key value

Select Name, SafetyID, [Desc]
From Country, SafetyIndex
Where SafetyID = Safety


Script 4

-- Three table implied join qualified with a key value.

Select Name, Language
From Country C, CountryLanguage CL, Language L
Where C.CountryID = CL.CountryID
and CL.LanguageID = L.LanguageID


Script 5 (parts 1-12)

-- 1. COUNT
SELECT COUNT(*) AS TotalCountries
FROM Country;

-- 2. MAX
SELECT MAX(CountryID) AS HighestCountryID
FROM Country;

-- 3. MIN
SELECT MIN(CountryID) AS LowestCountryID
FROM Country;

-- 4. AVG
SELECT AVG(CountryID) AS AverageCountryID
FROM Country;

-- 5. SUM
SELECT SUM(CountryID) AS TotalCountryIDs
FROM Country;

-- 6. UPPER
SELECT UPPER(CountryName) AS UpperCountryName
FROM Country;

-- 7. LOWER
SELECT LOWER(CountryName) AS LowerCountryName
FROM Country;

-- 8. LEN
SELECT CountryName, LEN(CountryName) AS NameLength
FROM Country;

-- 9. LEFT
SELECT CountryName, LEFT(CountryName, 3) AS FirstThreeLetters
FROM Country;

-- 10. RIGHT
SELECT CountryName, RIGHT(CountryName, 3) AS LastThreeLetters
FROM Country;

-- 11. REVERSE
SELECT CountryName, REVERSE(CountryName) AS ReversedCountryName
FROM Country;

-- 12. GETDATE
SELECT GETDATE() AS CurrentDateTime;


Script 6

-- Write an SQL statement that utilizes 'like' in the where clause

Select Name from Country
Where Name like 'Ca%'


Script 7

-- Demonstrate the use of the rowcount feature to return 4 rows from a table that has more than 4 rows

Set Rowcount 4
Select * from Country

(alternative)

-- Demonstrate the use of the rowcount feature to return 4 rows from a table that has more than 4 rows
Set rowcount 0
Select Top 10 * from Country


Script 8

-- Create a sql routine to insert values into the Person table

Declare @PersonID int = 0
Select @PersonID = Max(PersonID) +1 from Person
Insert into Person
	(PersonID, LName, FName)
Values
	(@PersonID, 'Smith', 'Suzzette')


Script 9

-- Create a sql routine to update one middle name in the Person table

Update Person
Set MName = 'Jaevyn'
Where PersonID = 109
Select * from Person
Order by PersonID Desc


Script 10

-- Create sql to truncate and populate a new table with at least 4 rows using data you supply in the insert statement. Use Safety table

Select * from SafetyIndex
Truncate Table SafetyIndex
Go
Insert into SafetyIndex
	(SafetyID, [Desc])
Values
	(1, 'Exercise Normal Precautions'),
	(2, 'Exercise Increased Caution'),
	(3, 'More Caution'),
	(4, 'Do Not Travel')


Script 11

-- Create a sql statement that inserts 2 countries for a person of your choice and 3 countries for another person of your choice

Insert into PersonCountry
	(PersonID, CountryID)
Values
	(2, 34),
	(2, 32),
	(2, 12)


Script 12

--- Create a query that uses group by with the countries and continents table

Select Continent.Name, Count(Country.Name)
From Country, CountryContinent, Continent
Where Country.CountryID = CountryContinent.CountryID
and CountryContinent.ContinentID = Continent.ContinentID
Group by Continent.Name


Script 13

-- Create a sql statement that utilizes the substring command
Select Substring(Name, 2, 7)
From Continent


Script 14

-- Demonstrate the use of distinct, ascending, descending in a query

Select Distinct LName, FName
From Person


Script 15

-- Demonstrate @@version

Select @@version


Script 16

-- How many languages in the Language table (numberr, not the list of records)

Select Count(*) as LangiageCount from Language


Script 18

-- Which continent had the most Countires

Select Ct.Name, Count(C.CountryID)
From Country C, CountryContinent CC, Continent Ct
Where C.CountryID = CC.CountryID
and Ct.ContinentID = CC.ContinentID
Group By Ct.Name


Script 19

-- Which Person member had the longest Last Name
Select TOP 1
	LName,
	Len(LName) AS LastNameLenghth
FROM Person
ORDER BY Len(LName) Desc;


Script 20

-- Write a script that creates the data to create a new Country as well with their Languages (at least 2) and their continent.
-- Create a second script to display the result.

INSERT INTO Country (CountryID, Name, Population, Location, Safety)
VALUES (900, 'Vatican City', 882, 'Europe', NULL);

INSERT INTO CountryContinent (CountryID, ContinentID)
VALUES (900, 3);

INSERT INTO CountryLanguage (CountryID, LanguageID, OfficialLanguage)
VALUES (900, 5, 'Y');

INSERT INTO CountryLanguage (CountryID, LanguageID, OfficialLanguage)
VALUES (900, 6, 'Y');


(#20 second script)

SELECT Country.Name AS Country,
       Continent.Name AS Continent,
       Language.Language,
       CountryLanguage.OfficialLanguage
FROM Country, Continent, CountryContinent, Language, CountryLanguage
WHERE Country.CountryID = CountryContinent.CountryID
AND Continent.ContinentID = CountryContinent.ContinentID
AND Country.CountryID = CountryLanguage.CountryID
AND Language.LanguageID = CountryLanguage.LanguageID
AND Country.CountryID = 900;
