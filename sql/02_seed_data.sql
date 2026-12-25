-- Sample data. Every person, club, sponsor and contact detail is fictional.
-- Some values are NULL on purpose, for the outer join and NULL-handling queries.

USE SCOUTINGDB;
GO

SET XACT_ABORT ON;
BEGIN TRANSACTION;

INSERT INTO AGENT (AgentID, Name, Phone, Email, Agency, Experience) VALUES
(1,  'Rafael Moura',     '555-0101', 'rafael@agents.example',  'Moura Football',    22),
(2,  'Bruno Keller',     '555-0102', 'bruno@agents.example',   'Keller Sports',     18),
(3,  'Simon Ashworth',   '555-0103', 'simon@agents.example',   'Ashworth Group',    15),
(4,  'Daniel Peretz',    '555-0104', 'daniel@agents.example',  'DP Management',     20),
(5,  'Arman Sadeghi',    '555-0105', 'arman@agents.example',   'Sadeghi Partners',  12),
(6,  'Paolo Ferrante',   '555-0106', 'paolo@agents.example',   'Ferrante Sport',    10),
(7,  'Ali Cimen',        '555-0107', 'ali@agents.example',     'Cimen Sports',       8),
(8,  'Mehmet Yilmaz',    NULL,       'mehmet@agents.example',  'MY Sports',          6),
(9,  'Luis Correa',      '555-0109', 'luis@agents.example',    'Correa Management',  9),
(10, 'Helen Brandt',     '555-0110', 'helen@agents.example',   'Brandt Sports',      7);

INSERT INTO REGION (RegionID, Name, Continent, Language, MainOffice, Budget) VALUES
(1,  'Western Europe',   'Europe',        'English',    'London, UK',              500000.00),
(2,  'Eastern Europe',   'Europe',        'Polish',     'Warsaw, Poland',          300000.00),
(3,  'Brazil',           'South America', 'Portuguese', 'Sao Paulo, Brazil',       450000.00),
(4,  'Southern Cone',    'South America', 'Spanish',    'Buenos Aires, Argentina', 250000.00),
(5,  'West Africa',      'Africa',        'French',     'Dakar, Senegal',          200000.00),
(6,  'East Africa',      'Africa',        'Swahili',    'Nairobi, Kenya',          150000.00),
(7,  'Middle East',      'Asia',          'Arabic',     'Dubai, UAE',              350000.00),
(8,  'Southeast Asia',   'Asia',          NULL,         'Singapore',               280000.00),
(9,  'North America',    'North America', 'English',    'New York, USA',           600000.00),
(10, 'Oceania',          'Oceania',       'English',    'Sydney, Australia',       180000.00);

INSERT INTO ORGANIZATION (OrgID, Name, FoundedYear, Stadium, City, Colors, OrgType) VALUES
(1,  'Northgate City FC',      1884, 'Northgate Stadium', 'Manchester', 'Blue/White',   'PRO_CLUB'),
(2,  'FC Costa Brava',         1902, 'Camp del Mar',      'Barcelona',  'Blue/Red',     'PRO_CLUB'),
(3,  'Canal Athletic',         1906, 'Canal Arena',       'Amsterdam',  'Red/White',    'PRO_CLUB'),
(4,  'Westfalen United',       1911, 'Westfalen Park',    'Dortmund',   'Yellow/Black', 'PRO_CLUB'),
(5,  'Atlantico Lisboa',       1908, 'Estadio Atlantico', 'Lisbon',     'Red/White',    'PRO_CLUB'),
(6,  'Costa Brava Academy',    1981, NULL,                'Barcelona',  'Blue/Red',     'YOUTH_ACADEMY'),
(7,  'Canal Youth Academy',    1967, NULL,                'Amsterdam',  'Red/White',    'YOUTH_ACADEMY'),
(8,  'Gulf Football Academy',  2006, NULL,                'Doha',       'Maroon/White', 'YOUTH_ACADEMY'),
(9,  'Ile-de-France Academy',  1990, NULL,                'Paris',      'Blue/White',   'YOUTH_ACADEMY'),
(10, 'Bosphorus SK',           1907, 'Bosphorus Park',    'Istanbul',   'Navy/White',   'PRO_CLUB');

INSERT INTO PRO_CLUB (OrgID, League, Budget, Sponsor, FanbaseSize) VALUES
(1,  'English Premier Division',    90000000.00, 'Skyline Airways',  5500000),
(2,  'Spanish Premier Division',    70000000.00, 'Soundwave',        8500000),
(3,  'Dutch Premier Division',      20000000.00, 'Tulip Telecom',    1000000),
(4,  'German Premier Division',     35000000.00, 'Rhein Chemicals',  4500000),
(5,  'Portuguese Premier Division', 15000000.00, 'Tejo Bank',        1400000),
(10, 'Turkish Premier Division',    12000000.00, 'Marmara Holding',  2500000);

INSERT INTO YOUTH_ACADEMY (OrgID, EduAffiliation, DormCapacity, DirectorName, Tuition) VALUES
(6,  'Costa Brava College',      120, 'Jordi Ferrer',   0.00),
(7,  'Canal Sports College',      80, 'Pieter Vos',     0.00),
(8,  'Gulf Sports University',   200, 'Ivan Castillo',  0.00),
(9,  'Paris Institute of Sport', 100, 'Gilles Moreau',  0.00);

INSERT INTO MATCH (MatchID, Date, Location, Weather, Referee, FinalScore) VALUES
(1,  '2026-02-10', 'Northgate Stadium, Manchester', 'Cloudy', 'Martin Hale',      '2-1'),
(2,  '2026-02-12', 'Camp del Mar, Barcelona',       'Sunny',  'Carlos Ibarra',    '3-0'),
(3,  '2026-02-14', 'Canal Arena, Amsterdam',        'Rainy',  'Joost de Wit',     '1-1'),
(4,  '2026-02-16', 'Westfalen Park, Dortmund',      'Cloudy', 'Felix Baumann',    '2-2'),
(5,  '2026-02-18', 'Estadio Atlantico, Lisbon',     'Sunny',  'Artur Nogueira',   '1-0'),
(6,  '2026-02-20', 'Bosphorus Park, Istanbul',      'Windy',  'Cenk Arslan',      '2-0'),
(7,  '2026-02-22', 'Northgate Stadium, Manchester', 'Snowy',  'Stefan Richter',   '3-2'),
(8,  '2026-02-24', 'Camp del Mar, Barcelona',       NULL,     'Stuart Holloway',  '0-0'),
(9,  '2026-02-26', 'Canal Arena, Amsterdam',        'Sunny',  'Clement Roux',     '4-1'),
(10, '2026-02-28', 'Westfalen Park, Dortmund',      'Sunny',  'Daniele Conti',    '2-1');

INSERT INTO SCOUT (ScoutID, Name, StartDate, Phone, Email, Specialization, RegionID, SupervisorID) VALUES
(1,  'Carlos Valdes',   '2020-01-10', '555-0201', 'carlos@scouting.example',  'Attacking Midfield', 1,  NULL),
(2,  'Hans Mueller',    '2019-03-15', '555-0202', 'hans@scouting.example',    'Centre Back',        2,  1),
(3,  'Emeka Obi',       '2021-06-01', '555-0203', 'emeka@scouting.example',   'Striker',            5,  1),
(4,  'Pierre Dupont',   '2018-09-20', '555-0204', 'pierre@scouting.example',  'Goalkeeper',         1,  NULL),
(5,  'Yusuf Karatas',   '2022-02-14', '555-0205', 'yusuf@scouting.example',   'Winger',             7,  4),
(6,  'Ricardo Silva',   '2020-07-30', '555-0206', 'ricardo@scouting.example', 'Full Back',          3,  4),
(7,  'James Okafor',    '2021-11-05', '555-0207', 'james@scouting.example',   'Box to Box',         6,  1),
(8,  'Luca Romano',     '2019-05-18', '555-0208', 'luca@scouting.example',    'Striker',            1,  NULL),
(9,  'Ahn Ji-ho',       '2023-01-09', '555-0209', 'ahn@scouting.example',     'Winger',             8,  8),
(10, 'Maria Santos',    '2022-08-22', '555-0210', 'maria@scouting.example',   'Attacking Midfield', 3,  6),
(11, 'Nora Lindqvist',  '2026-01-05', '555-0211', 'nora@scouting.example',    'Goalkeeper',         2,  2);

INSERT INTO PROSPECT (PlayerID, Name, DOB, Nationality, Foot, Position, AgentID) VALUES
(1,  'Iker Navarro',     '2006-09-14', 'Spanish',     'L', 'Right Winger',       2),
(2,  'Caio Barbosa',     '2006-03-02', 'Brazilian',   'R', 'Striker',            1),
(3,  'Theo Lambert',     '2005-11-23', 'French',      'R', 'Central Midfield',   3),
(4,  'Yanis Mercier',    '2005-06-17', 'French',      'R', 'Striker',            4),
(5,  'Owen Whitlock',    '2005-01-30', 'English',     'R', 'Central Midfield',   5),
(6,  'Moussa Diarra',    '2004-12-12', 'French',      'L', 'Right Winger',       6),
(7,  'Tomas Acosta',     '2004-08-26', 'Argentinian', 'R', 'Left Winger',        7),
(8,  'Sander Haugen',    '2005-04-05', 'Norwegian',   'R', 'Right Winger',       8),
(9,  'Tyler Brooks',     '2004-02-19', 'American',    'B', 'Attacking Midfield', 9),
(10, 'Faisal Al-Harbi',  '2004-07-08', 'Saudi',       'R', 'Right Back',         2),
(11, 'Emir Aktas',       '2006-05-21', 'Turkish',     'L', 'Left Back',          7),
(12, 'Jonas Weber',      '2006-10-03', 'German',      'R', 'Goalkeeper',         NULL);

INSERT INTO PHYSICAL_PROFILE (ProfileID, Height, Weight, Wingspan, SprintSpeed, Stamina, PlayerID) VALUES
(1,  172.00, 66.00, 174.00, 9.80, 85, 1),
(2,  181.00, 78.00, 183.00, 9.50, 88, 2),
(3,  176.00, 70.00, 178.00, 9.20, 90, 3),
(4,  184.00, 77.00, 186.00, 9.60, 84, 4),
(5,  174.00, 68.00, 176.00, 9.10, 92, 5),
(6,  179.00, 72.00, 181.00, 9.70, 86, 6),
(7,  180.00, 74.00, 182.00, 9.90, 87, 7),
(8,  177.00, 71.00, 179.00, 9.85, 83, 8),
(9,  175.00, 69.00, 177.00, 9.30, 89, 9),
(10, 178.00, 73.00, 180.00, 9.40, 81, 10),
(11, 176.00, 70.00, 178.00, 9.55, 86, 11);

INSERT INTO HIGHLIGHT_REEL (VideoID, URL, RecordDate, Duration, Resolution, Editor, PlayerID) VALUES
(1,  'https://reels.example.com/v/1',  '2026-01-10', 180, '4K',    'Carlos V',  1),
(2,  'https://reels.example.com/v/2',  '2026-01-12', 210, '4K',    'Emeka O',   2),
(3,  'https://reels.example.com/v/3',  '2026-01-14', 195, '1080p', 'Hans M',    3),
(4,  'https://reels.example.com/v/4',  '2026-01-16', 240, '4K',    'Pierre D',  4),
(5,  'https://reels.example.com/v/5',  '2026-01-18', 165, '1080p', 'Yusuf K',   5),
(6,  'https://reels.example.com/v/6',  '2026-01-20', 200, '4K',    'Ricardo S', 6),
(7,  'https://reels.example.com/v/7',  '2026-01-22', 185, '4K',    'James O',   7),
(8,  'https://reels.example.com/v/8',  '2026-01-24', 175, '1080p', 'Luca R',    8),
(9,  'https://reels.example.com/v/9',  '2026-01-26', 220, '4K',    'Ahn J',     9),
(10, 'https://reels.example.com/v/10', '2026-01-28', 190, '1080p', 'Maria S',   10);

INSERT INTO REPORT (ReportID, Date, Summary, Recommendation, OverallRating, ScoutID, PlayerID) VALUES
(1,  '2026-02-01', 'Exceptional dribbling and vision.',          'Sign immediately',       9.50, 1,  1),
(2,  '2026-02-02', 'Explosive pace and clinical finishing.',     'High priority target',   9.20, 2,  2),
(3,  '2026-02-03', 'Great composure and passing range.',         'Monitor closely',        8.80, 3,  3),
(4,  '2026-02-04', 'Physical presence with good technique.',     'Sign if price is right', 8.50, 4,  4),
(5,  '2026-02-05', 'Excellent pressing and work rate.',          'Sign immediately',       8.90, 5,  5),
(6,  '2026-02-06', 'Tricky winger with good delivery.',          'Monitor closely',        8.30, 6,  6),
(7,  '2026-02-07', 'Strong in duels and powerful shot.',         'High priority target',   8.70, 7,  7),
(8,  '2026-02-08', 'Fast and direct with good decision-making.', 'Sign if price is right', 8.40, 8,  8),
(9,  '2026-02-09', 'Creative and technically gifted.',           'Monitor closely',        8.20, 9,  9),
(10, '2026-02-10', 'Solid defensively, good in transition.',     'Sign if price is right', 7.90, 10, 10),
(11, '2026-02-15', 'Dribbling still a threat against a low block.', 'Sign immediately',    9.10, 4,  1);

INSERT INTO SKILL_GRADE (ReportID, Category, Score, Comments, Potential, CurrentAbility) VALUES
(1,  'Dribbling',  9.80, 'Outstanding for his age',       98, 82),
(1,  'Passing',    8.60, 'Finds team-mates under pressure', 92, 78),
(2,  'Finishing',  9.50, 'Clinical in front of goal',     96, 80),
(3,  'Passing',    9.00, 'Excellent range of passing',    92, 78),
(4,  'Heading',    8.50, 'Strong aerial presence',        87, 75),
(5,  'Pressing',   9.20, 'Tireless without the ball',     93, 79),
(6,  'Crossing',   8.30, 'Accurate delivery from wide',   85, 72),
(7,  'Shooting',   8.80, 'Powerful and accurate',         90, 77),
(8,  'Pace',       9.00, 'Quick over the first metres',   91, 76),
(9,  'Creativity', 8.50, 'Good vision and flair',         88, 74),
(10, 'Tackling',   7.90, 'Reliable in defensive duties',  82, 70);

INSERT INTO CONTRACT_OFFER (OfferID, OfferDate, WeeklySalary, ContractYears, SigningBonus, ExpirationDate, OrgID, PlayerID) VALUES
(1,  '2026-03-01', 25000.00, 5, 2000000.00, '2026-06-01', 1,  1),
(2,  '2026-03-02', 20000.00, 5, 1500000.00, '2026-06-02', 2,  2),
(3,  '2026-03-03', 15000.00, 4, 1000000.00, '2026-06-03', 3,  3),
(4,  '2026-03-04', 18000.00, 4, 1200000.00, '2026-06-04', 4,  4),
(5,  '2026-03-05', 16000.00, 4, 1100000.00, '2026-06-05', 5,  5),
(6,  '2026-03-06', 12000.00, 3, 800000.00,  '2026-06-06', 10, 6),
(7,  '2026-03-07', 17500.00, 5, 1300000.00, '2026-06-07', 1,  7),
(8,  '2026-03-08', 13000.00, 3, 900000.00,  '2026-06-08', 3,  8),
(9,  '2026-03-09', 11000.00, 3, NULL,       '2026-06-09', 4,  9),
(10, '2026-03-10', 10000.00, 3, 600000.00,  '2026-06-10', 5,  10),
(11, '2026-03-11', 23000.00, 4, 2200000.00, '2026-06-11', 2,  1);

-- Two teams per match
INSERT INTO PLAYS_IN (OrgID, MatchID) VALUES
(1, 1), (4, 1),
(2, 2), (5, 2),
(3, 3), (10, 3),
(4, 4), (2, 4),
(5, 5), (3, 5),
(10, 6), (1, 6),
(1, 7), (2, 7),
(2, 8), (3, 8),
(3, 9), (4, 9),
(4, 10), (5, 10);

COMMIT TRANSACTION;
GO
