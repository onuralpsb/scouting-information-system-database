-- Filtering, sorting, TOP and aggregation

USE SCOUTINGDB;
GO

-- All prospects
SELECT * FROM PROSPECT;

-- All contract offers
SELECT * FROM CONTRACT_OFFER;

-- Scout contact list
SELECT Name, Email, Specialization
FROM SCOUT;

-- Clubs and academies with their stadiums
SELECT Name, City, Stadium
FROM ORGANIZATION;

-- Left-footed prospects
SELECT Name, Nationality, Position
FROM PROSPECT
WHERE Foot = 'L';

-- Reports rated above 8.5
SELECT ReportID, Date, Recommendation, OverallRating
FROM REPORT
WHERE OverallRating > 8.5;

-- Scouts with a company email address
SELECT Name, Email, Phone
FROM SCOUT
WHERE Email LIKE '%@scouting.example';

-- Organizations with FC in their name
SELECT OrgID, Name, City
FROM ORGANIZATION
WHERE Name LIKE '%FC%';

-- Offers above 15,000 per week, highest first
SELECT OfferID, WeeklySalary, ContractYears
FROM CONTRACT_OFFER
WHERE WeeklySalary > 15000
ORDER BY WeeklySalary DESC;

-- Fastest prospects
SELECT PlayerID, SprintSpeed, Stamina
FROM PHYSICAL_PROFILE
WHERE SprintSpeed > 9.5
ORDER BY SprintSpeed DESC;

-- Agents with more than 10 years of experience
SELECT Name, Agency, Experience
FROM AGENT
WHERE Experience > 10
ORDER BY Agency ASC, Experience DESC;

-- Prospects born in 2005 or later
SELECT Name, DOB, Nationality
FROM PROSPECT
WHERE DOB > '2004-12-31'
ORDER BY Nationality ASC, Name ASC;

-- Five best-rated reports
SELECT TOP 5 ReportID, OverallRating, Recommendation
FROM REPORT
ORDER BY OverallRating DESC;

-- Five regions with the largest budgets
SELECT TOP 5 Name, Continent, Budget
FROM REGION
ORDER BY Budget DESC;

-- Longest 20 percent of highlight reels
SELECT TOP 20 PERCENT VideoID, URL, Duration
FROM HIGHLIGHT_REEL
ORDER BY Duration DESC;

-- Most experienced 20 percent of agents
SELECT TOP 20 PERCENT Name, Agency, Experience
FROM AGENT
ORDER BY Experience DESC;

-- Offers and salary totals by club
SELECT
    OrgID,
    COUNT(OfferID) AS TotalOffers,
    SUM(WeeklySalary) AS TotalSalaryOffered,
    MIN(ContractYears) AS MinimumContractLength,
    MAX(ContractYears) AS MaximumContractLength
FROM CONTRACT_OFFER
GROUP BY OrgID;

-- Region budgets by continent
SELECT
    Continent,
    COUNT(RegionID) AS NumberOfRegions,
    SUM(Budget) AS TotalBudget,
    MIN(Budget) AS SmallestBudget,
    MAX(Budget) AS LargestBudget
FROM REGION
GROUP BY Continent;

-- Tables in this database, from the standard catalog views
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

-- The same list from the SQL Server catalog
SELECT name AS TableName
FROM sys.tables;

-- The same list from the system procedure
EXEC sp_tables @table_owner = 'dbo', @table_type = "'TABLE'";
GO
