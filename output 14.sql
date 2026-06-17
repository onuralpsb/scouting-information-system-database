USE SCOUTINGDB;
GO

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

SELECT 
    Name,
    ASCII(LEFT(Name, 1)) AS FirstLetterASCII,
    CHAR(ASCII(LEFT(Name, 1))) AS CharFromASCII,
    LTRIM(TRIM(Name)) AS CleanName,
    REPLICATE('*', 3) + SPACE(1) + Name AS StarredName,
    CHARINDEX('e', Name) AS PositionOfE,
    PATINDEX('%FC%', Name) AS ContainsFC,
    STUFF(Name, 1, 3, 'NEW') AS StuffedName
FROM ORGANIZATION;

SELECT 
    DOB,
    YEAR(DOB) AS BirthYear,
    MONTH(DOB) AS BirthMonth,
    DAY(DOB) AS BirthDay,
    DATENAME(MONTH, DOB) AS MonthName,
    DATEDIFF(YEAR, DOB, GETDATE()) AS Age
FROM PROSPECT;

SELECT 
    OfferDate,
    ISDATE(CAST(OfferDate AS VARCHAR)) AS IsValidDate,
    DATEADD(YEAR, ContractYears, OfferDate) AS CalculatedExpirationDate
FROM CONTRACT_OFFER;

SELECT 
    OverallRating,
    ABS(OverallRating - 10) AS PointsFromPerfect,
    SQUARE(OverallRating) AS ScoreSquared,
    SQRT(OverallRating) AS ScoreSquareRoot,
    POWER(OverallRating, 3) AS ScoreCubed
FROM REPORT;

SELECT 
    WeeklySalary,
    CEILING(WeeklySalary / 3.0) AS CeilingDivision,
    FLOOR(WeeklySalary / 3.0) AS FloorDivision,
    ROUND(WeeklySalary, -3) AS RoundedToThousands,
    RAND() AS RandomMultiplier
FROM CONTRACT_OFFER;
GO