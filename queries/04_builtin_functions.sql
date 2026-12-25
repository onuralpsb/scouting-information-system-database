-- Built-in string, date and numeric functions

USE SCOUTINGDB;
GO

-- String functions on prospect names
SELECT
    UPPER(Name) AS UpperName,
    LOWER(Name) AS LowerName,
    LEN(Name) AS NameLength,
    REVERSE(Name) AS BackwardsName,
    LEFT(Name, 3) AS FirstThreeLetters,
    RIGHT(Name, 3) AS LastThreeLetters,
    SUBSTRING(Name, 2, 4) AS MidString,
    REPLACE(Name, 'a', '@') AS ReplacedText
FROM PROSPECT;

-- Character codes, trimming, searching and replacing on organization names
SELECT
    Name,
    ASCII(LEFT(Name, 1)) AS FirstLetterASCII,
    CHAR(ASCII(LEFT(Name, 1))) AS CharFromASCII,
    TRIM(Name) AS CleanName,
    REPLICATE('*', 3) + SPACE(1) + Name AS StarredName,
    CHARINDEX('e', Name) AS PositionOfE,
    PATINDEX('%FC%', Name) AS ContainsFC,
    STUFF(Name, 1, 3, 'NEW') AS StuffedName
FROM ORGANIZATION;

-- Date parts and age. CalculateAge gives completed years; DATEDIFF alone can be one year too high.
SELECT
    DOB,
    YEAR(DOB) AS BirthYear,
    MONTH(DOB) AS BirthMonth,
    DAY(DOB) AS BirthDay,
    DATENAME(MONTH, DOB) AS MonthName,
    DATEDIFF(YEAR, DOB, GETDATE()) AS YearBoundariesCrossed,
    dbo.CalculateAge(DOB, GETDATE()) AS Age
FROM PROSPECT;

-- Date arithmetic on contract offers
SELECT
    OfferDate,
    ISDATE(CAST(OfferDate AS VARCHAR(10))) AS IsValidDate,
    DATEADD(YEAR, ContractYears, OfferDate) AS ContractEndIfSignedOnOfferDate
FROM CONTRACT_OFFER;

-- Arithmetic on report ratings
SELECT
    OverallRating,
    ABS(OverallRating - 10) AS PointsFromPerfect,
    SQUARE(OverallRating) AS ScoreSquared,
    SQRT(OverallRating) AS ScoreSquareRoot,
    POWER(OverallRating, 3) AS ScoreCubed
FROM REPORT;

-- Rounding weekly salaries
SELECT
    WeeklySalary,
    CEILING(WeeklySalary / 3.0) AS CeilingDivision,
    FLOOR(WeeklySalary / 3.0) AS FloorDivision,
    ROUND(WeeklySalary, -3) AS RoundedToThousands
FROM CONTRACT_OFFER;
GO
