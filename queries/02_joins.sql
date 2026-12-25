-- Inner, outer, cross and self joins

USE SCOUTINGDB;
GO

-- INNER JOIN: prospects and their agents
SELECT P.Name AS ProspectName, A.Name AS AgentName
FROM PROSPECT P
JOIN AGENT A ON P.AgentID = A.AgentID;

-- INNER JOIN: scouts and their regions
SELECT S.Name AS ScoutName, R.Name AS RegionName
FROM SCOUT S
JOIN REGION R ON S.RegionID = R.RegionID;

-- INNER JOIN over three tables: who scouted whom, and when
SELECT R.Date, S.Name AS ScoutName, P.Name AS ProspectName
FROM REPORT R
JOIN SCOUT S ON R.ScoutID = S.ScoutID
JOIN PROSPECT P ON R.PlayerID = P.PlayerID;

-- INNER JOIN over three tables: which club made each offer
SELECT C.OfferDate, P.Name AS ProspectName, O.Name AS ClubName
FROM CONTRACT_OFFER C
JOIN PROSPECT P ON C.PlayerID = P.PlayerID
JOIN ORGANIZATION O ON C.OrgID = O.OrgID;

-- LEFT JOIN: all agents, including those without a prospect
SELECT A.Name AS AgentName, P.Name AS ProspectName
FROM AGENT A
LEFT OUTER JOIN PROSPECT P ON A.AgentID = P.AgentID;

-- LEFT JOIN: all organizations; only academies have a director
SELECT O.Name AS OrganizationName, Y.DirectorName
FROM ORGANIZATION O
LEFT OUTER JOIN YOUTH_ACADEMY Y ON O.OrgID = Y.OrgID;

-- RIGHT JOIN: all skill grades with their report summary
SELECT R.Summary, S.Category, S.Score
FROM REPORT R
RIGHT OUTER JOIN SKILL_GRADE S ON R.ReportID = S.ReportID;

-- RIGHT JOIN: all physical profiles with the prospect name
SELECT P.Name, PP.Height, PP.Weight
FROM PROSPECT P
RIGHT OUTER JOIN PHYSICAL_PROFILE PP ON P.PlayerID = PP.PlayerID;

-- FULL JOIN: scouts and ratings, including scouts without a report
SELECT S.Name AS ScoutName, R.OverallRating
FROM SCOUT S
FULL OUTER JOIN REPORT R ON S.ScoutID = R.ScoutID;

-- FULL JOIN: prospects and offers, including prospects without an offer
SELECT P.Name AS ProspectName, C.WeeklySalary
FROM PROSPECT P
FULL OUTER JOIN CONTRACT_OFFER C ON P.PlayerID = C.PlayerID;

-- CROSS JOIN: every region and organization pair
SELECT R.Name AS RegionName, O.Name AS OrganizationName
FROM REGION R
CROSS JOIN ORGANIZATION O;

-- CROSS JOIN: every scout and agent pair
SELECT S.Name AS ScoutName, A.Name AS AgentName
FROM SCOUT S
CROSS JOIN AGENT A;

-- Self join: scouts and their supervisors
SELECT Trainee.Name AS TraineeScout, Supervisor.Name AS SupervisorScout
FROM SCOUT Trainee
JOIN SCOUT Supervisor ON Trainee.SupervisorID = Supervisor.ScoutID;

-- Self join: pairs of prospects with the same nationality
SELECT P1.Name AS Player1, P2.Name AS Player2, P1.Nationality
FROM PROSPECT P1
JOIN PROSPECT P2 ON P1.Nationality = P2.Nationality AND P1.PlayerID < P2.PlayerID;
GO
