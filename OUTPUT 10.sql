USE SCOUTINGDB;
GO

SELECT P.Name AS ProspectName, A.Name AS AgentName
FROM PROSPECT P
JOIN AGENT A ON P.AgentID = A.AgentID;

SELECT S.Name AS ScoutName, R.Name AS RegionName
FROM SCOUT S
JOIN REGION R ON S.RegionID = R.RegionID;

SELECT R.Date, S.Name AS ScoutName, P.Name AS ProspectName
FROM REPORT R
JOIN SCOUT S ON R.ScoutID = S.ScoutID
JOIN PROSPECT P ON R.PlayerID = P.PlayerID;

SELECT C.OfferDate, P.Name AS ProspectName, O.Name AS ClubName
FROM CONTRACT_OFFER C
JOIN PROSPECT P ON C.PlayerID = P.PlayerID
JOIN ORGANIZATION O ON C.OrgID = O.OrgID;

SELECT A.Name AS AgentName, P.Name AS ProspectName
FROM AGENT A
LEFT OUTER JOIN PROSPECT P ON A.AgentID = P.AgentID;

SELECT O.Name AS OrganizationName, Y.DirectorName
FROM ORGANIZATION O
LEFT OUTER JOIN YOUTH_ACADEMY Y ON O.OrgID = Y.OrgID;

SELECT R.Summary, S.Category, S.Score
FROM REPORT R
RIGHT OUTER JOIN SKILL_GRADE S ON R.ReportID = S.ReportID;

SELECT P.Name, PP.Height, PP.Weight
FROM PROSPECT P
RIGHT OUTER JOIN PHYSICAL_PROFILE PP ON P.PlayerID = PP.PlayerID;

SELECT S.Name AS ScoutName, R.OverallRating
FROM SCOUT S
FULL OUTER JOIN REPORT R ON S.ScoutID = R.ScoutID;

SELECT P.Name AS ProspectName, C.WeeklySalary
FROM PROSPECT P
FULL OUTER JOIN CONTRACT_OFFER C ON P.PlayerID = C.PlayerID;

SELECT R.Name AS RegionName, O.Name AS ClubName
FROM REGION R
CROSS JOIN ORGANIZATION O;

SELECT S.Name AS ScoutName, A.Name AS AgentName
FROM SCOUT S
CROSS JOIN AGENT A;

SELECT Trainee.Name AS TraineeScout, Supervisor.Name AS SupervisorScout
FROM SCOUT Trainee
JOIN SCOUT Supervisor ON Trainee.SupervisorID = Supervisor.ScoutID;

SELECT P1.Name AS Player1, P2.Name AS Player2, P1.Nationality
FROM PROSPECT P1
JOIN PROSPECT P2 ON P1.Nationality = P2.Nationality AND P1.PlayerID < P2.PlayerID;
GO