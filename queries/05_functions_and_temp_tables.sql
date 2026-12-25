-- User-defined functions and a temporary table

USE SCOUTINGDB;
GO

-- Scalar function: the age of each prospect today
SELECT Name, dbo.CalculateAge(DOB, GETDATE()) AS Age
FROM PROSPECT;

-- Table-valued function: every right winger
SELECT PlayerID, Name, Nationality, Position
FROM dbo.GetPlayersByPosition('Right Winger');

-- Temporary table: offers with player and club names
DROP TABLE IF EXISTS #TempContractInfo;

SELECT P.Name AS PlayerName, C.WeeklySalary, C.ContractYears, O.Name AS ClubName
INTO #TempContractInfo
FROM PROSPECT P
JOIN CONTRACT_OFFER C ON P.PlayerID = C.PlayerID
JOIN ORGANIZATION O ON C.OrgID = O.OrgID;

-- Offers above 15,000 per week
SELECT PlayerName, WeeklySalary, ContractYears, ClubName
FROM #TempContractInfo
WHERE WeeklySalary > 15000;

-- Number of offers and weekly salary commitment by club
SELECT ClubName, COUNT(*) AS TotalOffers, SUM(WeeklySalary) AS WeeklySalaryTotal
FROM #TempContractInfo
GROUP BY ClubName;
GO

-- Show the function definitions
EXEC sp_helptext 'dbo.CalculateAge';
EXEC sp_helptext 'dbo.GetPlayersByPosition';
GO
