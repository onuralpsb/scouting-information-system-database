-- Subqueries, set operations and NULL handling

USE SCOUTINGDB;
GO

-- IN: prospects whose agent has more than 10 years of experience
SELECT Name, Position
FROM PROSPECT
WHERE AgentID IN (SELECT AgentID FROM AGENT WHERE Experience > 10);

-- Scalar subquery: offers above the average weekly salary
SELECT OfferID, WeeklySalary
FROM CONTRACT_OFFER
WHERE WeeklySalary > (SELECT AVG(WeeklySalary) FROM CONTRACT_OFFER);

-- EXISTS: clubs that have made an offer
SELECT Name, City
FROM ORGANIZATION O
WHERE EXISTS (SELECT 1 FROM CONTRACT_OFFER C WHERE C.OrgID = O.OrgID);

-- Correlated subquery: prospects with a report rated above 9
SELECT P.Name
FROM PROSPECT P
WHERE 9.0 < (SELECT MAX(OverallRating) FROM REPORT R WHERE R.PlayerID = P.PlayerID);

-- UNION: names of all scouts and agents, without duplicates
SELECT Name FROM SCOUT
UNION
SELECT Name FROM AGENT;

-- UNION: organization cities and match locations, without duplicates
SELECT City AS Location FROM ORGANIZATION
UNION
SELECT Location FROM MATCH;

-- UNION ALL: the same names, keeping duplicates
SELECT Name FROM SCOUT
UNION ALL
SELECT Name FROM AGENT;

-- UNION ALL: the same locations, keeping duplicates
SELECT City AS Location FROM ORGANIZATION
UNION ALL
SELECT Location FROM MATCH;

-- INTERSECT: prospects who have an offer
SELECT PlayerID FROM PROSPECT
INTERSECT
SELECT PlayerID FROM CONTRACT_OFFER;

-- INTERSECT: organizations that are youth academies
SELECT OrgID FROM ORGANIZATION
INTERSECT
SELECT OrgID FROM YOUTH_ACADEMY;

-- EXCEPT: prospects without an offer
SELECT PlayerID FROM PROSPECT
EXCEPT
SELECT PlayerID FROM CONTRACT_OFFER;

-- EXCEPT: organizations that are not professional clubs
SELECT OrgID FROM ORGANIZATION
EXCEPT
SELECT OrgID FROM PRO_CLUB;

-- ISNULL: a default for a missing phone number
SELECT Name, ISNULL(Phone, 'No Phone Provided') AS ContactPhone
FROM AGENT;

-- ISNULL: scouts without a supervisor are head scouts
SELECT Name, ISNULL(CAST(SupervisorID AS VARCHAR(20)), 'Head Scout') AS SupervisorStatus
FROM SCOUT;

-- COALESCE: a default for a missing language
SELECT Name, COALESCE(Language, 'Not Specified') AS RegionLanguage
FROM REGION;

-- COALESCE: a default for missing weather
SELECT Location, COALESCE(Weather, 'Unknown Weather') AS MatchWeather
FROM MATCH;

-- CASE: whether an offer includes a signing bonus
SELECT OfferID,
       CASE WHEN SigningBonus IS NULL THEN 'No Bonus'
            ELSE 'Bonus Included'
       END AS BonusInfo
FROM CONTRACT_OFFER;

-- CASE: academies have no stadium of their own
SELECT Name,
       CASE WHEN Stadium IS NULL THEN 'Uses Training Ground'
            ELSE Stadium
       END AS Venue
FROM ORGANIZATION;
GO
