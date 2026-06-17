USE SCOUTINGDB;
GO

-- RE-CREATE FUNCTIONS (Ensures they exist in the right database)
IF OBJECT_ID('dbo.CalculateAge', 'FN') IS NOT NULL DROP FUNCTION dbo.CalculateAge;
IF OBJECT_ID('dbo.GetPlayersByPosition', 'IF') IS NOT NULL DROP FUNCTION dbo.GetPlayersByPosition;
GO

CREATE FUNCTION dbo.CalculateAge (@BirthDate DATE)
RETURNS INT
AS
BEGIN
    DECLARE @Age INT;
    SET @Age = DATEDIFF(YEAR, @BirthDate, GETDATE());
    RETURN @Age;
END;
GO

CREATE FUNCTION dbo.GetPlayersByPosition (@Pos NVARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT PlayerID, Name, Nationality, Position
    FROM PROSPECT
    WHERE Position = @Pos
);
GO

-- ====================================================================
-- PART 1: FUNCTION RESULTS (FOR OUTPUT 19 & 20)
-- ====================================================================

-- Execution 1
SELECT Name, dbo.CalculateAge(DOB) AS Age FROM PROSPECT;

-- Execution 2
SELECT * FROM dbo.GetPlayersByPosition('Right Winger');

-- ====================================================================
-- PART 2: TEMP TABLE RESULTS (FOR OUTPUT 23 & 24)
-- ====================================================================

IF OBJECT_ID('tempdb..#TempContractInfo') IS NOT NULL DROP TABLE #TempContractInfo;

SELECT P.Name AS PlayerName, C.WeeklySalary, C.ContractYears, O.Name AS ClubName
INTO #TempContractInfo
FROM PROSPECT P
JOIN CONTRACT_OFFER C ON P.PlayerID = C.PlayerID
JOIN ORGANIZATION O ON C.OrgID = O.OrgID;

-- Query 1 on Temp Table
SELECT * FROM #TempContractInfo WHERE WeeklySalary > 150000;

-- Query 2 on Temp Table
SELECT ClubName, COUNT(*) AS TotalOffers, SUM(WeeklySalary) AS BudgetUsage
FROM #TempContractInfo
GROUP BY ClubName;
GO

-- ====================================================================
-- PART 3: DEFINITIONS (FOR OUTPUT 18)
-- ====================================================================
EXEC sp_helptext 'CalculateAge';
EXEC sp_helptext 'GetPlayersByPosition';
GO