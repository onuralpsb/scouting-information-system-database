USE SCOUTINGDB;
GO

SELECT * FROM PROSPECT;

SELECT * FROM CONTRACT_OFFER;

SELECT Name, Email, Specialization 
FROM SCOUT;

SELECT Name, City, Stadium 
FROM ORGANIZATION;

SELECT Name, Nationality, Position 
FROM PROSPECT 
WHERE Foot = 'L';

SELECT ReportID, Date, Recommendation, OverallRating 
FROM REPORT 
WHERE OverallRating > 8.5;

SELECT Name, Email, Phone 
FROM SCOUT 
WHERE Email LIKE '%@scout.com';

SELECT OrgID, Name, City 
FROM ORGANIZATION 
WHERE Name LIKE '%FC%';

SELECT OfferID, WeeklySalary, ContractYears 
FROM CONTRACT_OFFER 
WHERE WeeklySalary > 150000 
ORDER BY WeeklySalary DESC;

SELECT PlayerID, SprintSpeed, Stamina 
FROM PHYSICAL_PROFILE 
WHERE SprintSpeed > 9.5 
ORDER BY SprintSpeed DESC;

SELECT Name, Agency, Experience 
FROM AGENT 
WHERE Experience > 10 
ORDER BY Agency ASC, Experience DESC;

SELECT Name, DOB, Nationality 
FROM PROSPECT 
WHERE DOB > '2004-12-31' 
ORDER BY Nationality ASC, Name ASC;

SELECT TOP 5 ReportID, OverallRating, Recommendation 
FROM REPORT 
ORDER BY OverallRating DESC;

SELECT TOP 5 Name, Continent, Budget 
FROM REGION 
ORDER BY Budget DESC;

SELECT TOP 20 PERCENT VideoID, URL, Duration 
FROM HIGHLIGHT_REEL 
ORDER BY Duration DESC;

SELECT TOP 20 PERCENT Name, Agency, Experience 
FROM AGENT 
ORDER BY Experience DESC;

SELECT 
    OrgID, 
    COUNT(OfferID) AS TotalOffers, 
    SUM(WeeklySalary) AS TotalSalaryOffered, 
    MIN(ContractYears) AS MinimumContractLength, 
    MAX(ContractYears) AS MaximumContractLength
FROM CONTRACT_OFFER
GROUP BY OrgID;

SELECT 
    Continent, 
    COUNT(RegionID) AS NumberOfRegions, 
    SUM(Budget) AS TotalBudget, 
    MIN(Budget) AS SmallestBudget, 
    MAX(Budget) AS LargestBudget
FROM REGION
GROUP BY Continent;

SELECT TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_TYPE = 'BASE TABLE';

SELECT name AS TableName 
FROM sys.tables;

EXEC sp_tables @table_owner = 'dbo', @table_type = "'TABLE'";
GO