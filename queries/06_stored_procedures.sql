-- Calling the stored procedures

USE SCOUTINGDB;
GO

-- Average rating of prospect 1, who has two reports
DECLARE @ResultRating DECIMAL(4,2);
EXEC dbo.GetProspectRating @InPlayerID = 1, @OutAvgRating = @ResultRating OUTPUT;
SELECT @ResultRating AS AverageRatingForPlayer1;

-- Number of scouts in region 1
DECLARE @Counter INT;
EXEC dbo.CountRegionScouts @InRegionID = 1, @OutScoutCount = @Counter OUTPUT;
SELECT @Counter AS ScoutsInRegion1;
GO

-- Show the procedure definitions
EXEC sp_helptext 'dbo.GetProspectRating';
EXEC sp_helptext 'dbo.CountRegionScouts';
GO
