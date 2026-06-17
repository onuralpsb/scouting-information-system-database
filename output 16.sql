USE SCOUTINGDB;
GO

CREATE PROCEDURE GetProspectRating
    @InPlayerID INT,
    @OutAvgRating DECIMAL(4,2) OUTPUT
AS
BEGIN
    SELECT @OutAvgRating = AVG(OverallRating)
    FROM REPORT
    WHERE PlayerID = @InPlayerID;

    IF @OutAvgRating IS NULL
        SET @OutAvgRating = 0;
END;
GO

CREATE PROCEDURE CountRegionScouts
    @InRegionID INT,
    @OutScoutCount INT OUTPUT
AS
BEGIN
    SELECT @OutScoutCount = COUNT(ScoutID)
    FROM SCOUT
    WHERE RegionID = @InRegionID;
END;
GO

EXEC sp_helptext 'GetProspectRating';
EXEC sp_helptext 'CountRegionScouts';
GO

DECLARE @ResultRating DECIMAL(4,2);
EXEC GetProspectRating @InPlayerID = 1, @OutAvgRating = @ResultRating OUTPUT;
SELECT @ResultRating AS 'Average Rating for Player 1';

DECLARE @Counter INT;
EXEC CountRegionScouts @InRegionID = 1, @OutScoutCount = @Counter OUTPUT;
SELECT @Counter AS 'Total Scouts in Region 1';
GO