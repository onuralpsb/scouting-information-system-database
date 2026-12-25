-- User-defined functions

USE SCOUTINGDB;
GO

-- Age in completed years. DATEDIFF(YEAR, ...) only counts calendar-year boundaries,
-- so one year is taken off when this year's birthday is still to come.
CREATE OR ALTER FUNCTION dbo.CalculateAge (@BirthDate DATE, @OnDate DATE)
RETURNS INT
AS
BEGIN
    DECLARE @Years INT = DATEDIFF(YEAR, @BirthDate, @OnDate);
    RETURN CASE WHEN DATEADD(YEAR, @Years, @BirthDate) > @OnDate THEN @Years - 1 ELSE @Years END;
END;
GO

-- Prospects who play in a given position
CREATE OR ALTER FUNCTION dbo.GetPlayersByPosition (@Pos NVARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT PlayerID, Name, Nationality, Position
    FROM PROSPECT
    WHERE Position = @Pos
);
GO
