-- Checks functions, procedures, constraints and data against known answers.
-- The script stops with an error at the first wrong result.

USE SCOUTINGDB;
GO

SET NOCOUNT ON;

-- Age: before, on and after the birthday, and for someone born on 29 February
IF dbo.CalculateAge('2006-09-14', '2026-09-13') <> 19 THROW 50001, 'Age is wrong on the day before the birthday', 1;
IF dbo.CalculateAge('2006-09-14', '2026-09-14') <> 20 THROW 50001, 'Age is wrong on the birthday', 1;
IF dbo.CalculateAge('2006-01-01', '2026-12-31') <> 20 THROW 50001, 'Age is wrong after the birthday', 1;
IF dbo.CalculateAge('2004-02-29', '2025-02-27') <> 20 THROW 50001, 'Age is wrong for a leap-day birthday', 1;
PRINT 'PASS  CalculateAge';

IF (SELECT COUNT(*) FROM dbo.GetPlayersByPosition('Right Winger')) <> 3 THROW 50002, 'Expected 3 right wingers', 1;
PRINT 'PASS  GetPlayersByPosition';

DECLARE @Rating DECIMAL(4,2), @Scouts INT;
EXEC dbo.GetProspectRating @InPlayerID = 1, @OutAvgRating = @Rating OUTPUT;
IF @Rating IS NULL OR @Rating <> 9.30 THROW 50003, 'Expected an average rating of 9.30 for player 1', 1;
EXEC dbo.GetProspectRating @InPlayerID = 12, @OutAvgRating = @Rating OUTPUT;
IF @Rating IS NOT NULL THROW 50003, 'A player without reports must have no average rating', 1;
PRINT 'PASS  GetProspectRating';

EXEC dbo.CountRegionScouts @InRegionID = 1, @OutScoutCount = @Scouts OUTPUT;
IF @Scouts IS NULL OR @Scouts <> 3 THROW 50004, 'Expected 3 scouts in region 1', 1;
PRINT 'PASS  CountRegionScouts';

-- Every match has two teams
IF EXISTS (SELECT M.MatchID FROM MATCH M LEFT JOIN PLAYS_IN P ON P.MatchID = M.MatchID
           GROUP BY M.MatchID HAVING COUNT(P.OrgID) <> 2)
    THROW 50005, 'A match does not have exactly two teams', 1;
PRINT 'PASS  two teams per match';

-- Every organization has exactly one subtype row, and it matches OrgType
IF EXISTS (SELECT 1 FROM ORGANIZATION O
           LEFT JOIN PRO_CLUB C ON C.OrgID = O.OrgID
           LEFT JOIN YOUTH_ACADEMY Y ON Y.OrgID = O.OrgID
           WHERE (O.OrgType = 'PRO_CLUB' AND (C.OrgID IS NULL OR Y.OrgID IS NOT NULL))
              OR (O.OrgType = 'YOUTH_ACADEMY' AND (Y.OrgID IS NULL OR C.OrgID IS NOT NULL)))
    THROW 50006, 'An organization does not match its subtype', 1;
PRINT 'PASS  organization subtypes';

-- Youth academies cannot make contract offers
DECLARE @Rejected BIT = 0;
BEGIN TRY
    INSERT INTO CONTRACT_OFFER (OfferID, OrgID, PlayerID) VALUES (999, 6, 1);
    DELETE FROM CONTRACT_OFFER WHERE OfferID = 999;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() = 547 SET @Rejected = 1;
END CATCH;
IF @Rejected = 0 THROW 50007, 'An academy was able to make a contract offer', 1;
PRINT 'PASS  academies cannot make offers';
GO
