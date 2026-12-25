-- Indexes. Run once, after 01_schema.sql.

USE SCOUTINGDB;
GO

-- Reels are usually read by date range, so the table is clustered on RecordDate
-- and the primary key becomes a nonclustered index.
ALTER TABLE HIGHLIGHT_REEL DROP CONSTRAINT PK_HIGHLIGHT_REEL;

CREATE CLUSTERED INDEX CIX_HighlightReel_Date
ON HIGHLIGHT_REEL (RecordDate);

ALTER TABLE HIGHLIGHT_REEL
ADD CONSTRAINT PK_HIGHLIGHT_REEL PRIMARY KEY NONCLUSTERED (VideoID);

CREATE NONCLUSTERED INDEX IX_Prospect_Nationality
ON PROSPECT (Nationality);

CREATE UNIQUE INDEX UIX_Organization_Name
ON ORGANIZATION (Name);

-- SQL Server does not index foreign keys automatically.
CREATE NONCLUSTERED INDEX IX_Report_Player ON REPORT (PlayerID) INCLUDE (OverallRating);
CREATE NONCLUSTERED INDEX IX_ContractOffer_Player ON CONTRACT_OFFER (PlayerID);
GO
