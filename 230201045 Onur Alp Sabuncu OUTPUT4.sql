IF DB_ID('SCOUTINGDB') IS NULL
    CREATE DATABASE SCOUTINGDB;
GO
 
USE SCOUTINGDB;
GO
 
 
IF OBJECT_ID('PLAYS_IN',        'U') IS NOT NULL DROP TABLE PLAYS_IN;
IF OBJECT_ID('CONTRACT_OFFER',  'U') IS NOT NULL DROP TABLE CONTRACT_OFFER;
IF OBJECT_ID('SKILL_GRADE',     'U') IS NOT NULL DROP TABLE SKILL_GRADE;
IF OBJECT_ID('REPORT',          'U') IS NOT NULL DROP TABLE REPORT;
IF OBJECT_ID('HIGHLIGHT_REEL',  'U') IS NOT NULL DROP TABLE HIGHLIGHT_REEL;
IF OBJECT_ID('PHYSICAL_PROFILE','U') IS NOT NULL DROP TABLE PHYSICAL_PROFILE;
IF OBJECT_ID('PROSPECT',        'U') IS NOT NULL DROP TABLE PROSPECT;
IF OBJECT_ID('SCOUT',           'U') IS NOT NULL DROP TABLE SCOUT;
IF OBJECT_ID('YOUTH_ACADEMY',   'U') IS NOT NULL DROP TABLE YOUTH_ACADEMY;
IF OBJECT_ID('PRO_CLUB',        'U') IS NOT NULL DROP TABLE PRO_CLUB;
IF OBJECT_ID('ORGANIZATION',    'U') IS NOT NULL DROP TABLE ORGANIZATION;
IF OBJECT_ID('MATCH',           'U') IS NOT NULL DROP TABLE MATCH;
IF OBJECT_ID('REGION',          'U') IS NOT NULL DROP TABLE REGION;
IF OBJECT_ID('AGENT',           'U') IS NOT NULL DROP TABLE AGENT;
GO
 
 
CREATE TABLE AGENT (
    AgentID    INT          NOT NULL,
    Name       NVARCHAR(100) NOT NULL,
    Phone      NVARCHAR(20)  NULL,
    Email      NVARCHAR(100) NULL UNIQUE,
    Agency     NVARCHAR(150) NULL,
    Experience INT           NULL,
    CONSTRAINT PK_AGENT PRIMARY KEY (AgentID),
    CONSTRAINT CHK_AGENT_EXP CHECK (Experience >= 0)
);
GO
 
CREATE TABLE REGION (
    RegionID   INT           NOT NULL,
    Name       NVARCHAR(100) NOT NULL,
    Continent  NVARCHAR(50)  NULL,
    Language   NVARCHAR(50)  NULL,
    MainOffice NVARCHAR(150) NULL,
    Budget     DECIMAL(15,2) NULL,
    CONSTRAINT PK_REGION PRIMARY KEY (RegionID),
    CONSTRAINT CHK_REGION_BUDGET CHECK (Budget >= 0)
);
GO
 
CREATE TABLE ORGANIZATION (
    OrgID       INT           NOT NULL,
    Name        NVARCHAR(150) NOT NULL,
    FoundedYear INT           NULL,
    Stadium     NVARCHAR(150) NULL,
    City        NVARCHAR(100) NULL,
    Colors      NVARCHAR(100) NULL,
    OrgType     NVARCHAR(20)  NOT NULL,
    CONSTRAINT PK_ORGANIZATION PRIMARY KEY (OrgID),
    CONSTRAINT CHK_ORGTYPE CHECK (OrgType IN ('YOUTH_ACADEMY','PRO_CLUB'))
);
GO
 
CREATE TABLE YOUTH_ACADEMY (
    OrgID          INT           NOT NULL,
    EduAffiliation NVARCHAR(200) NULL,
    DormCapacity   INT           NULL,
    DirectorName   NVARCHAR(100) NULL,
    Tuition        DECIMAL(12,2) NULL,
    CONSTRAINT PK_YOUTH_ACADEMY    PRIMARY KEY (OrgID),
    CONSTRAINT FK_YA_ORGANIZATION  FOREIGN KEY (OrgID) REFERENCES ORGANIZATION(OrgID)
);
GO
 
CREATE TABLE PRO_CLUB (
    OrgID       INT           NOT NULL,
    League      NVARCHAR(100) NULL,
    Budget      DECIMAL(15,2) NULL,
    Sponsor     NVARCHAR(150) NULL,
    FanbaseSize BIGINT        NULL,
    CONSTRAINT PK_PRO_CLUB       PRIMARY KEY (OrgID),
    CONSTRAINT FK_PC_ORGANIZATION FOREIGN KEY (OrgID) REFERENCES ORGANIZATION(OrgID)
);
GO
 
CREATE TABLE MATCH (
    MatchID    INT           NOT NULL,
    Date       DATE          NULL,
    Location   NVARCHAR(200) NULL,
    Weather    NVARCHAR(100) NULL,
    Referee    NVARCHAR(100) NULL,
    FinalScore NVARCHAR(20)  NULL,
    CONSTRAINT PK_MATCH PRIMARY KEY (MatchID)
);
GO
 
CREATE TABLE SCOUT (
    ScoutID        INT           NOT NULL,
    Name           NVARCHAR(100) NOT NULL,
    StartDate      DATE          NULL,
    Phone          NVARCHAR(20)  NULL,
    Email          NVARCHAR(100) NULL UNIQUE,
    Specialization NVARCHAR(100) NULL,
    RegionID       INT           NULL,
    SupervisorID   INT           NULL,
    CONSTRAINT PK_SCOUT            PRIMARY KEY (ScoutID),
    CONSTRAINT FK_SCOUT_REGION     FOREIGN KEY (RegionID)     REFERENCES REGION(RegionID),
    CONSTRAINT FK_SCOUT_SUPERVISOR FOREIGN KEY (SupervisorID) REFERENCES SCOUT(ScoutID)
);
GO
 
CREATE TABLE PROSPECT (
    PlayerID    INT           NOT NULL,
    Name        NVARCHAR(100) NOT NULL,
    DOB         DATE          NULL,
    Nationality NVARCHAR(50)  NULL,
    Foot        CHAR(1)       NULL,
    Position    NVARCHAR(50)  NULL,
    AgentID     INT           NULL,
    CONSTRAINT PK_PROSPECT       PRIMARY KEY (PlayerID),
    CONSTRAINT FK_PROSPECT_AGENT FOREIGN KEY (AgentID) REFERENCES AGENT(AgentID),
    CONSTRAINT CHK_FOOT          CHECK (Foot IN ('L','R','B'))
);
GO
 
CREATE TABLE PHYSICAL_PROFILE (
    ProfileID   INT           NOT NULL,
    Height      DECIMAL(5,2)  NULL,
    Weight      DECIMAL(5,2)  NULL,
    Wingspan    DECIMAL(5,2)  NULL,
    SprintSpeed DECIMAL(5,2)  NULL,
    Stamina     INT           NULL,
    PlayerID    INT           NOT NULL UNIQUE,
    CONSTRAINT PK_PHYSICAL_PROFILE PRIMARY KEY (ProfileID),
    CONSTRAINT FK_PP_PROSPECT      FOREIGN KEY (PlayerID) REFERENCES PROSPECT(PlayerID),
    CONSTRAINT CHK_PP_STAMINA      CHECK (Stamina BETWEEN 1 AND 100)
);
GO
 
CREATE TABLE HIGHLIGHT_REEL (
    VideoID    INT           NOT NULL,
    URL        NVARCHAR(500) NULL,
    RecordDate DATE          NULL,
    Duration   INT           NULL,
    Resolution NVARCHAR(20)  NULL,
    Editor     NVARCHAR(100) NULL,
    PlayerID   INT           NOT NULL,
    CONSTRAINT PK_HIGHLIGHT_REEL PRIMARY KEY (VideoID),
    CONSTRAINT FK_HR_PROSPECT    FOREIGN KEY (PlayerID) REFERENCES PROSPECT(PlayerID),
    CONSTRAINT CHK_HR_DURATION   CHECK (Duration > 0)
);
GO
 
CREATE TABLE REPORT (
    ReportID       INT           NOT NULL,
    Date           DATE          NULL,
    Summary        NVARCHAR(MAX) NULL,
    Recommendation NVARCHAR(500) NULL,
    OverallRating  DECIMAL(4,2)  NULL,
    ScoutID        INT           NOT NULL,
    PlayerID       INT           NOT NULL,
    CONSTRAINT PK_REPORT          PRIMARY KEY (ReportID),
    CONSTRAINT FK_REPORT_SCOUT    FOREIGN KEY (ScoutID)  REFERENCES SCOUT(ScoutID),
    CONSTRAINT FK_REPORT_PROSPECT FOREIGN KEY (PlayerID) REFERENCES PROSPECT(PlayerID),
    CONSTRAINT CHK_REPORT_RATING  CHECK (OverallRating BETWEEN 0 AND 10)
);
GO
 
CREATE TABLE SKILL_GRADE (
    ReportID       INT           NOT NULL,
    Category       NVARCHAR(100) NOT NULL,
    Score          DECIMAL(4,2)  NULL,
    Comments       NVARCHAR(MAX) NULL,
    Potential      INT           NULL,
    CurrentAbility INT           NULL,
    CONSTRAINT PK_SKILL_GRADE PRIMARY KEY (ReportID, Category),
    CONSTRAINT FK_SG_REPORT   FOREIGN KEY (ReportID) REFERENCES REPORT(ReportID) ON DELETE CASCADE,
    CONSTRAINT CHK_SG_SCORE   CHECK (Score BETWEEN 0 AND 10),
    CONSTRAINT CHK_SG_POT     CHECK (Potential BETWEEN 1 AND 100),
    CONSTRAINT CHK_SG_CA      CHECK (CurrentAbility BETWEEN 1 AND 100)
);
GO
 
CREATE TABLE CONTRACT_OFFER (
    OfferID        INT           NOT NULL,
    OfferDate      DATE          NULL,
    WeeklySalary   DECIMAL(12,2) NULL,
    ContractYears  INT           NULL,
    SigningBonus   DECIMAL(12,2) NULL,
    ExpirationDate DATE          NULL,
    OrgID          INT           NOT NULL,
    PlayerID       INT           NOT NULL,
    CONSTRAINT PK_CONTRACT_OFFER PRIMARY KEY (OfferID),
    CONSTRAINT FK_CO_PRO_CLUB    FOREIGN KEY (OrgID)    REFERENCES PRO_CLUB(OrgID),
    CONSTRAINT FK_CO_PROSPECT    FOREIGN KEY (PlayerID) REFERENCES PROSPECT(PlayerID),
    CONSTRAINT CHK_CO_SALARY     CHECK (WeeklySalary >= 0),
    CONSTRAINT CHK_CO_YEARS      CHECK (ContractYears > 0)
);
GO
 
CREATE TABLE PLAYS_IN (
    OrgID   INT NOT NULL,
    MatchID INT NOT NULL,
    CONSTRAINT PK_PLAYS_IN        PRIMARY KEY (OrgID, MatchID),
    CONSTRAINT FK_PI_ORGANIZATION FOREIGN KEY (OrgID)   REFERENCES ORGANIZATION(OrgID),
    CONSTRAINT FK_PI_MATCH        FOREIGN KEY (MatchID) REFERENCES MATCH(MatchID)
);
GO
 
 
INSERT INTO AGENT (AgentID, Name, Phone, Email, Agency, Experience) VALUES
(1,  'Jorge Mendes',    '0034600001', 'jorge@gestifute.com',   'Gestifute',       22),
(2,  'Mino Raiola',     '0039600002', 'mino@raiola.com',       'Raiola Sports',   18),
(3,  'Jonathan Barnett','0044600003', 'jonathan@stellar.com',  'Stellar Group',   15),
(4,  'Pini Zahavi',     '0044600004', 'pini@zahavi.com',       'ZA Sports',       20),
(5,  'Kia Joorabchian', '0044600005', 'kia@joor.com',          'Joorabchian Ltd', 12),
(6,  'Federico Pastorello','0039600006','fede@pastorello.com', 'P1 Sports',       10),
(7,  'Ali Cimen',       '0090600007', 'ali@cimen.com',         'Cimen Sports',     8),
(8,  'Mehmet Yilmaz',   '0090600008', 'mehmet@mysports.com',   'MY Sports',        6),
(9,  'Luis Correa',     '0034600009', 'luis@correa.com',       'Correa Mgmt',      9),
(10, 'David Barnett',   '0044600010', 'david@dbsports.com',    'DB Sports',        7);
GO
 
INSERT INTO REGION (RegionID, Name, Continent, Language, MainOffice, Budget) VALUES
(1,  'Western Europe',   'Europe',        'English',    'London, UK',         500000.00),
(2,  'Eastern Europe',   'Europe',        'Russian',    'Warsaw, Poland',     300000.00),
(3,  'South America',    'South America', 'Portuguese', 'Sao Paulo, Brazil',  450000.00),
(4,  'Central America',  'South America', 'Spanish',    'Buenos Aires, ARG',  250000.00),
(5,  'West Africa',      'Africa',        'French',     'Dakar, Senegal',     200000.00),
(6,  'East Africa',      'Africa',        'Swahili',    'Nairobi, Kenya',     150000.00),
(7,  'Middle East',      'Asia',          'Arabic',     'Dubai, UAE',         350000.00),
(8,  'Southeast Asia',   'Asia',          'English',    'Singapore',          280000.00),
(9,  'North America',    'North America', 'English',    'New York, USA',      600000.00),
(10, 'Oceania',          'Oceania',       'English',    'Sydney, Australia',  180000.00);
GO
 
INSERT INTO ORGANIZATION (OrgID, Name, FoundedYear, Stadium, City, Colors, OrgType) VALUES
(1,  'Manchester City FC',      1880, 'Etihad Stadium',        'Manchester',   'Blue/White',   'PRO_CLUB'),
(2,  'FC Barcelona',            1899, 'Camp Nou',              'Barcelona',    'Blue/Red',     'PRO_CLUB'),
(3,  'Ajax Amsterdam',          1900, 'Johan Cruyff Arena',    'Amsterdam',    'Red/White',    'PRO_CLUB'),
(4,  'Borussia Dortmund',       1909, 'Signal Iduna Park',     'Dortmund',     'Yellow/Black', 'PRO_CLUB'),
(5,  'Benfica',                 1904, 'Estadio da Luz',        'Lisbon',       'Red/White',    'PRO_CLUB'),
(6,  'La Masia Academy',        1979, NULL,                    'Barcelona',    'Blue/Red',     'YOUTH_ACADEMY'),
(7,  'Ajax Youth Academy',      1965, NULL,                    'Amsterdam',    'Red/White',    'YOUTH_ACADEMY'),
(8,  'Aspire Academy',          2004, NULL,                    'Doha',         'Maroon/White', 'YOUTH_ACADEMY'),
(9,  'Clairefontaine Academy',  1988, NULL,                    'Clairefontaine','Blue/White',  'YOUTH_ACADEMY'),
(10, 'Galatasaray SK',          1905, 'Rams Park',             'Istanbul',     'Yellow/Red',   'PRO_CLUB');
GO
 
INSERT INTO PRO_CLUB (OrgID, League, Budget, Sponsor, FanbaseSize) VALUES
(1,  'Premier League',     900000000.00, 'Etihad Airways',    55000000),
(2,  'La Liga',            700000000.00, 'Spotify',           350000000),
(3,  'Eredivisie',         200000000.00, 'Ziggo',             10000000),
(4,  'Bundesliga',         350000000.00, 'Evonik',            55000000),
(5,  'Primeira Liga',      150000000.00, 'NOS',               14000000),
(10, 'Süper Lig',          120000000.00, 'Nef',               25000000);
GO
 
INSERT INTO YOUTH_ACADEMY (OrgID, EduAffiliation, DormCapacity, DirectorName, Tuition) VALUES
(6,  'Universitat de Barcelona', 120, 'Patrick Kluivert',  0.00),
(7,  'Universiteit van Amsterdam', 80, 'Jaap de Groot',    0.00),
(8,  'Qatar University',          200, 'Ivan Bravo',        0.00),
(9,  'INF Clairefontaine',        100, 'Gilles Eyquem',     0.00);
GO
 
INSERT INTO MATCH (MatchID, Date, Location, Weather, Referee, FinalScore) VALUES
(1,  '2026-02-10', 'Etihad Stadium, Manchester',  'Cloudy',  'Michael Oliver',   '2-1'),
(2,  '2026-02-12', 'Camp Nou, Barcelona',          'Sunny',   'Carlos del Cerro', '3-0'),
(3,  '2026-02-14', 'Johan Cruyff Arena, Amsterdam','Rainy',   'Bjorn Kuipers',    '1-1'),
(4,  '2026-02-16', 'Signal Iduna Park, Dortmund',  'Cloudy',  'Felix Brych',      '2-2'),
(5,  '2026-02-18', 'Estadio da Luz, Lisbon',       'Sunny',   'Artur Soares Dias','1-0'),
(6,  '2026-02-20', 'Rams Park, Istanbul',           'Windy',   'Cüneyt Cakir',     '2-0'),
(7,  '2026-02-22', 'Allianz Arena, Munich',         'Snowy',   'Sascha Stegemann', '3-2'),
(8,  '2026-02-24', 'Wembley Stadium, London',       'Cloudy',  'Stuart Attwell',   '0-0'),
(9,  '2026-02-26', 'Parc des Princes, Paris',       'Sunny',   'Clement Turpin',   '4-1'),
(10, '2026-02-28', 'Olimpico, Rome',                'Sunny',   'Daniele Orsato',   '2-1');
GO
 
INSERT INTO SCOUT (ScoutID, Name, StartDate, Phone, Email, Specialization, RegionID, SupervisorID) VALUES
(1,  'Carlos Valdes',   '2020-01-10', '0034601001', 'carlos@scout.com',  'Attacking Midfield', 1,  NULL),
(2,  'Hans Mueller',    '2019-03-15', '0049601002', 'hans@scout.com',    'Centre Back',        2,  1),
(3,  'Emeka Obi',       '2021-06-01', '0234601003', 'emeka@scout.com',   'Striker',            5,  1),
(4,  'Pierre Dupont',   '2018-09-20', '0033601004', 'pierre@scout.com',  'Goalkeeper',         1,  NULL),
(5,  'Yusuf Karatas',   '2022-02-14', '0090601005', 'yusuf@scout.com',   'Winger',             7,  4),
(6,  'Ricardo Silva',   '2020-07-30', '0055601006', 'ricardo@scout.com', 'Full Back',          3,  4),
(7,  'James Okafor',    '2021-11-05', '0234601007', 'james@scout.com',   'Box to Box',         6,  1),
(8,  'Luca Romano',     '2019-05-18', '0039601008', 'luca@scout.com',    'Striker',            1,  NULL),
(9,  'Ahn Ji-ho',       '2023-01-09', '0082601009', 'ahn@scout.com',     'Winger',             8,  8),
(10, 'Maria Santos',    '2022-08-22', '0055601010', 'maria@scout.com',   'Attacking Midfield', 3,  6);
GO
 
INSERT INTO PROSPECT (PlayerID, Name, DOB, Nationality, Foot, Position, AgentID) VALUES
(1,  'Lamine Yamal',      '2007-07-13', 'Spanish',    'R', 'Right Winger',      2),
(2,  'Endrick Felipe',    '2006-07-21', 'Brazilian',  'R', 'Striker',           1),
(3,  'Warren Zaire-Emery','2006-03-08', 'French',     'R', 'Central Midfield',  3),
(4,  'Mathys Tel',        '2005-04-27', 'French',     'R', 'Striker',           4),
(5,  'Kobbie Mainoo',     '2005-04-19', 'English',    'R', 'Central Midfield',  5),
(6,  'Ibrahim Diao',      '2005-06-04', 'French',     'L', 'Right Winger',      6),
(7,  'Alejandro Garnacho','2004-07-01', 'Argentinian','L', 'Left Winger',       7),
(8,  'Antonio Nusa',      '2005-08-09', 'Norwegian',  'R', 'Right Winger',      8),
(9,  'Caden Clark',       '2003-05-03', 'American',   'R', 'Attacking Midfield',9),
(10, 'Saud Abdulhamid',   '2003-03-25', 'Saudi',      'R', 'Right Back',        10);
GO
 
INSERT INTO PHYSICAL_PROFILE (ProfileID, Height, Weight, Wingspan, SprintSpeed, Stamina, PlayerID) VALUES
(1,  170.00, 65.00, 172.00, 9.80, 85, 1),
(2,  180.00, 78.00, 182.00, 9.50, 88, 2),
(3,  175.00, 70.00, 177.00, 9.20, 90, 3),
(4,  183.00, 77.00, 185.00, 9.60, 84, 4),
(5,  173.00, 68.00, 175.00, 9.10, 92, 5),
(6,  178.00, 72.00, 180.00, 9.70, 86, 6),
(7,  180.00, 75.00, 182.00, 9.90, 87, 7),
(8,  176.00, 71.00, 178.00, 9.85, 83, 8),
(9,  174.00, 69.00, 176.00, 9.30, 89, 9),
(10, 179.00, 74.00, 181.00, 9.40, 81, 10);
GO
 
INSERT INTO HIGHLIGHT_REEL (VideoID, URL, RecordDate, Duration, Resolution, Editor, PlayerID) VALUES
(1,  'https://reels.scout.com/v/1',  '2026-01-10', 180, '4K',   'Carlos V',  1),
(2,  'https://reels.scout.com/v/2',  '2026-01-12', 210, '4K',   'Emeka O',   2),
(3,  'https://reels.scout.com/v/3',  '2026-01-14', 195, '1080p','Hans M',    3),
(4,  'https://reels.scout.com/v/4',  '2026-01-16', 240, '4K',   'Pierre D',  4),
(5,  'https://reels.scout.com/v/5',  '2026-01-18', 165, '1080p','Yusuf K',   5),
(6,  'https://reels.scout.com/v/6',  '2026-01-20', 200, '4K',   'Ricardo S', 6),
(7,  'https://reels.scout.com/v/7',  '2026-01-22', 185, '4K',   'James O',   7),
(8,  'https://reels.scout.com/v/8',  '2026-01-24', 175, '1080p','Luca R',    8),
(9,  'https://reels.scout.com/v/9',  '2026-01-26', 220, '4K',   'Ahn J',     9),
(10, 'https://reels.scout.com/v/10', '2026-01-28', 190, '1080p','Maria S',   10);
GO
 
INSERT INTO REPORT (ReportID, Date, Summary, Recommendation, OverallRating, ScoutID, PlayerID) VALUES
(1,  '2026-02-01', 'Exceptional dribbling and vision.',          'Sign immediately',      9.50, 1, 1),
(2,  '2026-02-02', 'Explosive pace and clinical finishing.',     'High priority target',  9.20, 2, 2),
(3,  '2026-02-03', 'Great composure and passing range.',         'Monitor closely',       8.80, 3, 3),
(4,  '2026-02-04', 'Physical presence with good technique.',     'Sign if price is right',8.50, 4, 4),
(5,  '2026-02-05', 'Excellent pressing and work rate.',          'Sign immediately',      8.90, 5, 5),
(6,  '2026-02-06', 'Tricky winger with good delivery.',          'Monitor closely',       8.30, 6, 6),
(7,  '2026-02-07', 'Strong in duels and powerful shot.',         'High priority target',  8.70, 7, 7),
(8,  '2026-02-08', 'Fast and direct with good decision-making.', 'Sign if price is right',8.40, 8, 8),
(9,  '2026-02-09', 'Creative and technically gifted.',           'Monitor closely',       8.20, 9, 9),
(10, '2026-02-10', 'Solid defensively, good in transition.',     'Sign if price is right',7.90, 10, 10);
GO
 
INSERT INTO SKILL_GRADE (ReportID, Category, Score, Comments, Potential, CurrentAbility) VALUES
(1,  'Dribbling',  9.80, 'World class at his age',         98, 82),
(2,  'Finishing',  9.50, 'Clinical in front of goal',      96, 80),
(3,  'Passing',    9.00, 'Excellent range of passing',     92, 78),
(4,  'Heading',    8.50, 'Strong aerial presence',         87, 75),
(5,  'Pressing',   9.20, 'Tireless pressing machine',      93, 79),
(6,  'Crossing',   8.30, 'Accurate delivery from wide',   85, 72),
(7,  'Shooting',   8.80, 'Powerful and accurate',          90, 77),
(8,  'Pace',       9.00, 'Incredible acceleration',        91, 76),
(9,  'Creativity', 8.50, 'Good vision and flair',          88, 74),
(10, 'Tackling',   7.90, 'Reliable in defensive duties',  82, 70);
GO
 
INSERT INTO CONTRACT_OFFER (OfferID, OfferDate, WeeklySalary, ContractYears, SigningBonus, ExpirationDate, OrgID, PlayerID) VALUES
(1,  '2026-03-01', 250000.00, 5, 20000000.00, '2026-06-01', 1, 1),
(2,  '2026-03-02', 200000.00, 5, 15000000.00, '2026-06-02', 2, 2),
(3,  '2026-03-03', 150000.00, 4, 10000000.00, '2026-06-03', 3, 3),
(4,  '2026-03-04', 180000.00, 4, 12000000.00, '2026-06-04', 4, 4),
(5,  '2026-03-05', 160000.00, 4, 11000000.00, '2026-06-05', 5, 5),
(6,  '2026-03-06', 120000.00, 3, 8000000.00,  '2026-06-06', 10, 6),
(7,  '2026-03-07', 175000.00, 5, 13000000.00, '2026-06-07', 1, 7),
(8,  '2026-03-08', 130000.00, 3, 9000000.00,  '2026-06-08', 3, 8),
(9,  '2026-03-09', 110000.00, 3, 7000000.00,  '2026-06-09', 4, 9),
(10, '2026-03-10', 100000.00, 3, 6000000.00,  '2026-06-10', 5, 10);
GO
 
INSERT INTO PLAYS_IN (OrgID, MatchID) VALUES
(1,  1),
(2,  2),
(3,  3),
(4,  4),
(5,  5),
(10, 6),
(1,  7),
(2,  8),
(3,  9),
(4,  10);
GO
 
 
SELECT * FROM AGENT;
SELECT * FROM REGION;
SELECT * FROM ORGANIZATION;
SELECT * FROM YOUTH_ACADEMY;
SELECT * FROM PRO_CLUB;
SELECT * FROM MATCH;
SELECT * FROM SCOUT;
SELECT * FROM PROSPECT;
SELECT * FROM PHYSICAL_PROFILE;
SELECT * FROM HIGHLIGHT_REEL;
SELECT * FROM REPORT;
SELECT * FROM SKILL_GRADE;
SELECT * FROM CONTRACT_OFFER;
SELECT * FROM PLAYS_IN;
