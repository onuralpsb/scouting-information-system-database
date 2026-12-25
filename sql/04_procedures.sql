-- Stored procedures

USE SCOUTINGDB;
GO

-- Average rating over all of a prospect's reports, or NULL if there are none
CREATE OR ALTER PROCEDURE dbo.GetProspectRating
    @InPlayerID INT,
    @OutAvgRating DECIMAL(4,2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT @OutAvgRating = AVG(OverallRating)
    FROM REPORT
    WHERE PlayerID = @InPlayerID;
END;
GO

-- Number of scouts who work in a region
CREATE OR ALTER PROCEDURE dbo.CountRegionScouts
    @InRegionID INT,
    @OutScoutCount INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT @OutScoutCount = COUNT(ScoutID)
    FROM SCOUT
    WHERE RegionID = @InRegionID;
END;
GO
