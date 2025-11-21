USE aot_world;

-- ============================================
-- 1. Insert Squads (LeaderID temporarily NULL)
-- ============================================
INSERT INTO SQUAD (SquadID, SquadName, Formation, Specialty, EstablishedDate)
VALUES
(1, 'Special Operations Squad', 'Tactical', 'Elite Combat & Titan Kill', '848-01-10'),
(2, 'Levi Squad', 'Assault', 'Titan Suppression', '849-05-21'),
(3, 'Garrison East Wing', 'Defense', 'Wall Protection', '845-03-12'),
(4, 'Cadet Training Squad 34th', 'Training', 'New Recruits', '850-07-12'),
(5, 'Survey Corps Squad 5', 'Recon', 'Deep Territory Exploration', '847-11-05'),
(6, 'Medical Support Unit', 'Support', 'Medical Evacuation', '846-02-18');

-- ============================================
-- 2. Insert Soldiers (SquadID set to NULL initially)
-- ============================================
INSERT INTO SOLDIER (SoldierID, FirstName, LastName, Age, Branch, `Rank`, `Status`, HomeDistrict, EnlistmentDate, Street, District, City, SquadID)
VALUES
(1, 'Eren', 'Yeager', 19, 'Scout Regiment', 'Private', 'Active', 'Shiganshina', '850-01-10', '12 Wall Rd', 'South', 'Shiganshina', 1),
(2, 'Mikasa', 'Ackerman', 19, 'Scout Regiment', 'Corporal', 'Active', 'Shiganshina', '850-01-10', '33 Titan Ln', 'North', 'Shiganshina', 1),
(3, 'Armin', 'Arlert', 19, 'Scout Regiment', 'Strategist', 'Active', 'Trost', '850-01-10', '19 Library St', 'East', 'Trost', 5),
(4, 'Levi', 'Ackerman', 34, 'Scout Regiment', 'Captain', 'Active', 'Underground', '845-06-11', '1 Division HQ', 'Central', 'Mitras', 2),
(5, 'Jean', 'Kirstein', 20, 'Scout Regiment', 'Sergeant', 'Active', 'Trost', '850-01-10', '21 Main St', 'South', 'Trost', 5),
(6, 'Connie', 'Springer', 19, 'Scout Regiment', 'Private', 'Active', 'Ragako', '850-01-10', '4 Farm Rd', 'West', 'Ragako', 5),
(7, 'Sasha', 'Braus', 19, 'Scout Regiment', 'Private', 'Deceased', 'Dauper', '850-01-10', '89 Hunt St', 'South', 'Dauper', 5),
(8, 'Hange', 'Zoë', 32, 'Scout Regiment', 'Commander', 'Deceased', 'Mitras', '844-04-13', '77 Base St', 'Central', 'Mitras', 1),
(9, 'Erwin', 'Smith', 39, 'Scout Regiment', 'Commander', 'Deceased', 'Mitras', '841-02-03', '1 HQ Rd', 'Central', 'Mitras', 1),
(10, 'Marco', 'Bodt', 20, 'Cadet Corps', 'Cadet', 'Deceased', 'Trost', '849-01-11', '1 Cadet Dr', 'East', 'Trost', 4),
(11, 'Hannes', 'Unknown', 45, 'Garrison', 'Captain', 'Deceased', 'Trost', '830-03-05', '90 Wall St', 'West', 'Trost', 3),
(12, 'Dot', 'Pixis', 58, 'Garrison', 'Commander', 'Active', 'Krolva', '820-02-14', '88 Ale Rd', 'Central', 'Krolva', 3),
(13, 'Ian', 'Dietrich', 27, 'Garrison', 'Squad Leader', 'Deceased', 'Trost', '840-12-02', '4 Watch St', 'East', 'Trost', 3),
(14, 'Rico', 'Brzenska', 28, 'Garrison', 'Corporal', 'Active', 'Trost', '840-12-02', '17 Post Rd', 'North', 'Trost', 3),
(15, 'Annie', 'Leonhart', 21, 'Military Police', 'Private', 'Missing', 'Stohess', '849-07-08', '100 Quiet Ln', 'West', 'Stohess', 6),
(16, 'Reiner', 'Braun', 21, 'Scout Regiment', 'Warrior', 'Missing', 'Liberio', '849-05-03', '10 Barracks Rd', 'North', 'Liberio', 2),
(17, 'Bertholdt', 'Hoover', 22, 'Scout Regiment', 'Warrior', 'Missing', 'Liberio', '849-05-03', '12 Barracks Rd', 'North', 'Liberio', 2),
(18, 'Yelena', 'Unknown', 30, 'Military Police', 'Lieutenant', 'Active', 'Marley', '847-03-03', '77 Ocean Blvd', 'West', 'Marley', 6),
(19, 'Onyankopon', 'Unknown', 30, 'Scout Regiment', 'Technician', 'Active', 'Marley', '847-03-03', '70 Ocean Blvd', 'West', 'Marley', NULL),
(20, 'Floch', 'Forster', 20, 'Scout Regiment', 'Private', 'Deceased', 'Trost', '850-01-10', '12 Harper Rd', 'South', 'Trost', NULL),
(21, 'Gabi', 'Braun', 15, 'Cadet Corps', 'Cadet', 'Active', 'Marley', '851-01-01', '11 Youth St', 'West', 'Marley', NULL),
(22, 'Falco', 'Grice', 15, 'Cadet Corps', 'Cadet', 'Active', 'Marley', '851-01-01', '9 Youth St', 'West', 'Marley', NULL),
(23, 'Nicolo', 'Unknown', 27, 'Garrison', 'Cook', 'Active', 'Liberio', '847-01-03', '12 Port St', 'East', 'Liberio', NULL),
(24, 'Mina', 'Carolina', 20, 'Scout Regiment', 'Private', 'Deceased', 'Trost', '849-01-10', '22 Flower Rd', 'South', 'Trost', NULL),
(25, 'Samuel', 'Linke-Jackson', 21, 'Scout Regiment', 'Private', 'Deceased', 'Mitras', '849-02-01', '9 Market Ln', 'Central', 'Mitras', NULL),
(26, 'Carla', 'Yeager', 40, 'Garrison', 'Civilian Support', 'Deceased', 'Shiganshina', '820-03-05', '7 Home St', 'South', 'Shiganshina', NULL),
(27, 'Grisha', 'Yeager', 42, 'Garrison', 'Doctor', 'Deceased', 'Shiganshina', '820-03-05', '7 Home St', 'South', 'Shiganshina', NULL),
(28, 'Keith', 'Shadis', 55, 'Cadet Corps', 'Instructor', 'Retired', 'Wall Rose', '830-11-23', '10 Training Rd', 'East', 'Mitras', 4),
(29, 'Marlowe', 'Freudenberg', 23, 'Military Police', 'Private', 'Deceased', 'Mitras', '848-01-01', '6 Parade St', 'North', 'Mitras', NULL),
(30, 'Hitch', 'Dreyse', 23, 'Military Police', 'Guard', 'Active', 'Mitras', '849-01-02', '12 Station Ln', 'East', 'Mitras', NULL);

-- ============================================
-- 3. Assign Leaders to Squads
-- ============================================
UPDATE SQUAD SET LeaderID = 4 WHERE SquadID = 2;
UPDATE SQUAD SET LeaderID = 2 WHERE SquadID = 1;
UPDATE SQUAD SET LeaderID = 12 WHERE SquadID = 3;
UPDATE SQUAD SET LeaderID = 28 WHERE SquadID = 4;
UPDATE SQUAD SET LeaderID = 3 WHERE SquadID = 5;
UPDATE SQUAD SET LeaderID = 23 WHERE SquadID = 6;

-- ============================================
-- 4. Insert Titans (15 Titans)
-- ============================================
INSERT INTO TITAN (TitanID, TitanType, Height, Location, ThreatLevel, Classification, FirstSighted)
VALUES
(1, 'Pure Titan', 4.5, 'Shiganshina District', 'Moderate', 'Mindless', '845-03-02'),
(2, 'Pure Titan', 7.2, 'Trost District', 'Moderate', 'Mindless', '845-03-03'),
(3, 'Pure Titan', 13.0, 'Ragako Village', 'High', 'Abnormal', '846-04-11'),
(4, 'Pure Titan', 9.0, 'Forest of Giant Trees', 'Moderate', 'Abnormal', '847-05-23'),
(5, 'Cart Titan', 4.0, 'Marley Coast', 'High', 'Shifter', '845-12-12'),
(6, 'Armored Titan', 15.0, 'Wall Maria Breach', 'Extreme', 'Shifter', '845-03-02'),
(7, 'Colossal Titan', 60.0, 'Trost Gate', 'Extreme', 'Shifter', '845-03-03'),
(8, 'Beast Titan', 17.0, 'Wall Rose Perimeter', 'High', 'Shifter', '847-02-10'),
(9, 'Jaw Titan', 5.0, 'Liberio', 'High', 'Shifter', '846-04-05'),
(10, 'Female Titan', 14.0, 'Stohess District', 'Extreme', 'Shifter', '850-01-20'),
(11, 'Founding Titan', 15.0, 'Paths Realm', 'Extreme', 'Coordinate', '848-01-05'),
(12, 'Attack Titan', 15.0, 'Shiganshina District', 'Extreme', 'Shifter', '848-01-05'),
(13, 'War Hammer Titan', 15.0, 'Liberio Arena', 'Extreme', 'Shifter', '850-01-08'),
(14, 'Pure Titan', 8.0, 'Utopia District', 'Moderate', 'Mindless', '846-02-17'),
(15, 'Mindless Titan', 6.5, 'Krolva District', 'Low', 'Mindless', '847-06-06');

-- ============================================
-- 5. Titan Abilities (multi-valued, realistic)
-- ============================================
INSERT INTO TITAN_ABILITIES (TitanID, Ability)
VALUES
(5, 'Fast Endurance Movement'),
(5, 'Cargo Transport'),
(6, 'Armored Skin'),
(6, 'High Impact Charge'),
(7, 'Steam Explosion'),
(7, 'Massive Body Heat'),
(7, 'Wall Breach Capability'),
(8, 'Rock Throwing Precision'),
(8, 'Beast-Like Coordination'),
(8, 'Commander of Titan Swarm'),
(9, 'Super Speed'),
(9, 'Enhanced Jaw Strength'),
(10, 'Combat Intelligence'),
(10, 'Hardening'),
(10, 'Lethal Instinct Tracking'),
(11, 'Coordinate Power'),
(11, 'Memory Manipulation'),
(11, 'Titan Control'),
(12, 'Future Memory Inheritance'),
(12, 'Combat Reflex Prediction'),
(13, 'Weapon Creation with Hardening'),
(13, 'Crystal Cocoon Defense');

-- ============================================
-- 6. Insert Walls (Wall Maria, Rose, Sina + districts)
-- ============================================
INSERT INTO WALL (WallID, WallName, District, IntegrityStatus, LastInspection, Thickness)
VALUES
(1, 'Wall Maria', 'Shiganshina', 12.5, '845-01-02', 30.0),
(2, 'Wall Rose', 'Trost', 83.0, '850-05-12', 28.0),
(3, 'Wall Rose', 'Utopia', 80.2, '850-04-17', 28.0),
(4, 'Wall Sina', 'Stohess', 92.5, '850-03-21', 32.0),
(5, 'Wall Sina', 'Mitras', 95.0, '850-06-11', 32.0);

-- ============================================
-- 7. Insert Wall Guard Assignments (25 records)
-- ============================================
INSERT INTO WALL_GUARD_ASSIGNMENTS (WallID, GuardSoldierID, AssignmentDate)
VALUES
(1, 11, '844-12-02'),
(1, 14, '844-12-02'),
(2, 12, '849-03-21'),
(2, 14, '849-03-22'),
(2, 24, '849-03-22'),
(3, 11, '849-04-10'),
(3, 14, '849-04-11'),
(3, 24, '849-04-11'),
(4, 15, '850-01-20'),
(4, 30, '850-01-21'),
(5, 12, '850-02-02'),
(5, 15, '850-02-03'),
(2, 28, '849-08-07'),
(3, 28, '849-08-08'),
(1, 12, '844-10-10'),
(4, 12, '850-05-02'),
(5, 11, '850-06-03'),
(5, 14, '850-06-03'),
(2, 24, '850-01-08'),
(3, 15, '850-02-11'),
(4, 28, '850-03-15'),
(5, 24, '850-04-15'),
(3, 12, '849-10-20'),
(2, 14, '849-10-21'),
(1, 11, '844-11-30');

-- ============================================
-- 8. Insert Territories (20 total)
-- ============================================
INSERT INTO TERRITORY (TerritoryID, RegionName, ControlStatus, TitanDensity, Explored, RiskLevel)
VALUES
(1, 'Shiganshina Outskirts', 'Lost', 9.8, TRUE, 'Critical'),
(2, 'Trost Outskirts', 'Contested', 6.2, TRUE, 'High'),
(3, 'Forest of Giant Trees', 'Contested', 4.5, TRUE, 'High'),
(4, 'Krolva District Fields', 'Secure', 2.1, TRUE, 'Medium'),
(5, 'Dauper Forest', 'Secure', 1.0, TRUE, 'Low'),
(6, 'Utopia Outer Ring', 'Contested', 3.4, TRUE, 'Medium'),
(7, 'Stohess Industrial Zone', 'Secure', 0.3, FALSE, 'Low'),
(8, 'Mitras Inner Zone', 'Secure', 0.0, TRUE, 'Low'),
(9, 'Ragako Village', 'Lost', 7.4, TRUE, 'High'),
(10, 'Marley Beach', 'Secure', 0.0, TRUE, 'Low'),
(11, 'Liberio Internment Zone', 'Secure', 0.5, TRUE, 'Low'),
(12, 'Paths Realm', 'Lost', 10.0, FALSE, 'Critical'),
(13, 'Old Survey Corps Route A', 'Contested', 3.9, TRUE, 'Medium'),
(14, 'Old Survey Corps Route B', 'Lost', 8.7, TRUE, 'High'),
(15, 'Northern Mountain Pass', 'Secure', 0.8, TRUE, 'Low'),
(16, 'Eastern Riverlands', 'Secure', 0.2, TRUE, 'Low'),
(17, 'Western Hunting Grounds', 'Secure', 0.4, TRUE, 'Low'),
(18, 'Yeager Basement Zone', 'Secure', 0.0, FALSE, 'Low'),
(19, 'Southern Supply Road', 'Contested', 3.1, TRUE, 'Medium'),
(20, 'Highland Fog Region', 'Contested', 4.4, FALSE, 'High');

-- ============================================
-- 9. Insert Territory Resources (40+ entries)
-- ============================================
INSERT INTO TERRITORY_RESOURCES (TerritoryID, Resource)
VALUES
(1, 'Abandoned Grain'),
(1, 'Broken Tools'),
(2, 'Scavenged Meat'),
(2, 'Leftover Supplies'),
(3, 'Large Timber'),
(3, 'Herbal Medicine'),
(4, 'Cattle'),
(4, 'Fresh Water'),
(5, 'Wild Game'),
(5, 'Berries'),
(6, 'Stone Deposits'),
(6, 'Iron Ore'),
(7, 'Industrial Scrap'),
(8, 'Processed Metal'),
(8, 'Weapon Stockpiles'),
(9, 'Corrupted Farmland'),
(9, 'Shattered Buildings'),
(10, 'Marine Fish'),
(10, 'Salt Deposits'),
(11, 'Construction Materials'),
(12, 'Unknown Substance'),
(12, 'Ancient Remains'),
(13, 'Navigation Markers'),
(14, 'Old Survey Gear'),
(14, 'Titan Tissue Samples'),
(15, 'Mountain Herbs'),
(16, 'River Fish'),
(17, 'Wild Animals'),
(18, 'Old Records'),
(19, 'Supply Carts'),
(19, 'Broken Wagons'),
(20, 'Fog Minerals'),
(20, 'Rock Formations'),
(5, 'Medicinal Roots'),
(7, 'Manufacturing Waste'),
(10, 'Shellfish'),
(11, 'Processed Steel'),
(12, 'Red Sand'),
(13, 'Mossy Logs'),
(17, 'Hunting Tools'),
(15, 'Climbing Equipment'),
(3, 'Rare Flowers'),
(6, 'Deep Iron Veins'),
(9, 'Corrupted Wood'),
(2, 'Weapon Fragments');

-- ============================================
-- 10. Insert Missions (10 total)
-- ============================================
INSERT INTO MISSION (MissionID, MissionName, Date, Objective, CommanderID, Status, SuccessRating)
VALUES
(1, 'Retake Shiganshina', '850-01-17', 'Seal Wall Maria and stop the Titans entering the inner territory.', 4, 'Completed', 0.92),
(2, 'Trost District Defense', '845-03-03', 'Evacuate civilians and defend Trost gate.', 11, 'Completed', 0.70),
(3, 'Forest Titan Capture', '847-06-15', 'Capture the Female Titan alive.', 4, 'Failed', 0.45),
(4, 'Ragako Investigation', '846-09-09', 'Investigate mysterious Titan outbreak.', 8, 'Completed', 0.80),
(5, 'Wall Rose Perimeter Sweep', '847-05-25', 'Eliminate approaching Titans and scout the perimeter.', 12, 'Completed', 0.76),
(6, 'Liberio Assault', '850-01-07', 'Strike Marley internment zone and retrieve the War Hammer Titan.', 4, 'Completed', 0.89),
(7, 'Stohess Titan Containment', '850-01-20', 'Trap the Female Titan in Stohess District.', 2, 'Completed', 0.83),
(8, 'Marley Coastal Patrol', '847-12-11', 'Secure Marley coastline and monitor Titan activity.', 19, 'Active', 0.60),
(9, 'Paths Exploration Mission', '849-08-22', 'Investigate strange "Paths" transmissions.', 3, 'Failed', 0.30),
(10, 'Northern Mountain Sweep', '848-09-11', 'Remove Titans near mountain pass.', 5, 'Completed', 0.66);

-- ============================================
-- 11. Insert Intelligence Reports (15)
-- ============================================
INSERT INTO INTELLIGENCE_REPORT (ReportID, Title, Date, ReporterID, Classification, Content, Reliability)
VALUES
(1, 'Massive Titan Spotted Near Wall Rose', '847-02-10', 3, 'High', 'A Beast-like Titan was observed throwing boulders.', 0.88),
(2, 'Unusual Titan Movement in Ragako', '846-09-09', 8, 'High', 'Titans appear to originate from Ragako residents.', 0.95),
(3, 'Female Titan Exhibits Strategic Behavior', '847-06-15', 2, 'Top Secret', 'Titan showed avoidance patterns and high intelligence.', 0.91),
(4, 'Colossal Titan Reappearance', '845-03-03', 1, 'High', 'Same Titan breached the gate again.', 0.80),
(5, 'Abnormal Titan Detected Near Utopia', '846-02-17', 6, 'Medium', 'Tall Titan running erratically toward farmlands.', 0.75),
(6, 'Beast Titan Vocal Commands', '847-05-25', 12, 'Top Secret', 'Titan appears to direct Pure Titans.', 0.94),
(7, 'Paths Realm Signal Detected', '849-08-22', 3, 'Top Secret', 'Unknown voice echo observed.', 0.60),
(8, 'Jaw Titan Raid Warning', '846-04-05', 16, 'High', 'Fast Titan likely preparing a strike.', 0.89),
(9, 'War Hammer Titan Cocoon Formation', '850-01-07', 18, 'Top Secret', 'Titan produced weapon structures from hardened matter.', 0.97),
(10, 'Mindless Titan Cluster Observed', '846-04-11', 6, 'Low', 'Several Pure Titans moving as group.', 0.55),
(11, 'Marley Shore Titan Sighting', '847-12-11', 19, 'Medium', 'Abnormal Titan emerging from water.', 0.72),
(12, 'Stohess District Titan Alarm', '850-01-20', 15, 'High', 'Female Titan broke free from capture perimeter.', 0.83),
(13, 'Northern Pass Quiet', '848-09-11', 5, 'Low', 'No Titan movement detected.', 0.40),
(14, 'Old Route Titan Nest', '847-03-18', 6, 'Medium', 'Abandoned Survey Route B contains several resting Titans.', 0.70),
(15, 'Paths Energy Distortion', '849-08-22', 8, 'Top Secret', 'Energy pulses detected with unknown origin.', 0.92);

-- ============================================
-- 12. Insert Titan Behaviors (35 total)
-- ============================================
INSERT INTO TITAN_BEHAVIOR (BehaviorID, TitanID, ObservedBehavior, Time, WeatherConditions, ObserverReportID)
VALUES
(1, 8, 'Threw large boulders with extreme precision.', '847-02-10 06:12:00', 'Clear', 1),
(2, 3, 'Running abnormal in zig-zag pattern.', '846-04-11 14:23:00', 'Cloudy', 10),
(3, 10, 'Attempted to trap soldiers using debris.', '847-06-15 15:10:00', 'Rainy', 3),
(4, 7, 'Generated massive steam blast.', '845-03-03 10:44:00', 'Foggy', 4),
(5, 6, 'Charged head-first into wall segment.', '845-03-02 09:33:00', 'Clear', 4),
(6, 9, 'Leapt at high speed between rooftops.', '846-04-05 13:11:00', 'Windy', 8),
(7, 5, 'Carried cargo on elongated spine.', '845-12-12 08:50:00', 'Snowy', 11),
(8, 12, 'Demonstrated future memory flash.', '848-01-05 12:55:00', 'Clear', 7),
(9, 11, 'Influenced Titan behavior remotely.', '847-05-25 11:40:00', 'Overcast', 6),
(10, 14, 'Wandered aimlessly near Utopia District.', '846-02-17 17:30:00', 'Clear', 5),
(11, 2, 'Walked toward Trost storerooms.', '845-03-03 11:33:00', 'Clear', 4),
(12, 1, 'Crawled into abandoned home.', '845-03-02 14:02:00', 'Rainy', 10),
(13, 9, 'Bit through armored carriage.', '846-04-05 13:35:00', 'Dry', 8),
(14, 13, 'Generated multiple hardened weapons.', '850-01-07 16:24:00', 'Clear', 9),
(15, 8, 'Communicated in deep growl-like sounds.', '847-02-10 06:22:00', 'Clear', 1),
(16, 4, 'Attempted to climb massive tree.', '847-05-23 09:40:00', 'Sunny', 3),
(17, 3, 'Slowly circled Ragako outskirts.', '846-04-11 15:05:00', 'Cloudy', 10),
(18, 7, 'Triggered explosion-level steam discharge.', '845-03-03 10:55:00', 'Foggy', 4),
(19, 6, 'Cracked its armored plate on impact.', '845-03-02 09:40:00', 'Clear', 4),
(20, 12, 'Entered trance-like stillness.', '848-01-05 12:59:00', 'Clear', 7),
(21, 11, 'Released Titan command pulse.', '847-05-25 11:47:00', 'Overcast', 6),
(22, 10, 'Displayed evasive combat awareness.', '847-06-15 15:15:00', 'Rainy', 3),
(23, 1, 'Consumed wildlife.', '845-03-02 14:32:00', 'Rainy', 10),
(24, 14, 'Stumbled into farmland.', '846-02-17 17:45:00', 'Clear', 5),
(25, 15, 'Resting in Krolva outskirts.', '847-06-06 08:05:00', 'Sunny', 1),
(26, 2, 'Attempted to break into granary.', '845-03-03 11:45:00', 'Clear', 4),
(27, 9, 'Crushed abandoned wagon.', '846-04-05 13:47:00', 'Dry', 8),
(28, 13, 'Hardened into crystal shell.', '850-01-07 16:29:00', 'Clear', 9),
(29, 8, 'Summoned nearby pure Titans.', '847-02-10 06:28:00', 'Clear', 1),
(30, 12, 'Transformed back into human.', '848-01-05 13:01:00', 'Clear', 7),
(31, 3, 'Observed near Ragako church.', '846-04-11 16:10:00', 'Cloudy', 10),
(32, 4, 'Jumped between trees.', '847-05-23 10:22:00', 'Sunny', 3),
(33, 10, 'Attacked scouting formation.', '847-06-15 15:30:00', 'Rainy', 3),
(34, 7, 'Collapsed from heat emission.', '845-03-03 11:14:00', 'Foggy', 4),
(35, 6, 'Recovered from wall collision.', '845-03-02 09:50:00', 'Clear', 4);

-- ============================================
-- 13. Insert Equipment (40 items)
-- ============================================
INSERT INTO EQUIPMENT (EquipmentID, Type, `Condition`, AssignedTo, MaintenanceDate, SerialNumber, Manufacturer)
VALUES
(1, 'ODM Gear', 'Good', 1, '850-01-03', 'ODM-2341', 'Mitras Forge'),
(2, 'ODM Gear', 'Worn', 2, '850-01-02', 'ODM-2335', 'Mitras Forge'),
(3, 'ODM Gear', 'Damaged', 6, '850-01-11', 'ODM-1995', 'Mitras Forge'),
(4, 'ODM Gear', 'Good', 4, '850-01-03', 'ODM-0001', 'Foundry HQ'),
(5, 'Spear', 'Good', 12, '849-12-13', 'SP-8821', 'Garrison Steel'),
(6, 'Shield', 'New', 14, '849-12-01', 'SH-2291', 'Wall Rose Smiths'),
(7, 'Rifle', 'Good', 19, '847-12-10', 'RF-9901', 'Marley Iron'),
(8, 'Blade Set', 'New', 1, '850-01-10', 'BD-1001', 'Scout Workshop'),
(9, 'Medical Kit', 'Good', 23, '849-11-03', 'MD-8822', 'Mitras Medical'),
(10, 'ODM Gas Tank', 'Good', 6, '850-01-11', 'GAS-1201', 'Wall Rose Refinery'),
(11, 'Ammo Pack', 'New', 19, '847-12-11', 'AMMO-1001', 'Marley Arms'),
(12, 'Hammer', 'Good', 24, '848-01-01', 'HM-4410', 'Utopia Tools'),
(13, 'Ax', 'Worn', 24, '848-01-01', 'AX-6633', 'Utopia Tools'),
(14, 'Sniper Rifle', 'Good', 21, '851-01-01', 'SR-1121', 'Marley Elite Foundry'),
(15, 'Combat Knife', 'Good', 28, '848-05-02', 'CK-2811', 'Wall Sina Steel'),
(16, 'Torch', 'New', 5, '850-01-03', 'TR-8891', 'Mitras Forge'),
(17, 'Rope', 'Good', 5, '850-01-05', 'RP-8871', 'Mitras Tools'),
(18, 'Grapple Hook', 'Good', 5, '850-01-06', 'GH-9311', 'Scout Workshop'),
(19, 'Signal Flare Gun', 'Good', 12, '849-10-10', 'FL-1001', 'Wall Rose Smiths'),
(20, 'Anti-Titan Shell', 'New', 19, '847-12-11', 'ATS-7712', 'Marley Arms'),
(21, 'Repair Kit', 'Good', 23, '849-11-03', 'REP-4411', 'Mitras Tools'),
(22, 'Ration Pack', 'New', 5, '850-01-03', 'RT-9981', 'Mitras Supplies'),
(23, 'Garrison Armor', 'Good', 12, '849-12-12', 'GA-8871', 'Wall Rose Smiths'),
(24, 'Medical Stretchers', 'Good', 23, '849-11-01', 'MS-1101', 'Mitras Medical'),
(25, 'Detonator', 'Damaged', 8, '848-01-02', 'DET-1233', 'Research Lab'),
(26, 'Explosive Charge', 'Good', 1, '850-01-10', 'EXP-8821', 'Research Lab'),
(27, 'Toolkit', 'Good', 28, '848-05-03', 'TK-1188', 'Mitras Tools'),
(28, 'Training Sword', 'Worn', 21, '851-01-02', 'TS-0021', 'Cadet Forge'),
(29, 'Mounted Crossbow', 'Good', 12, '849-12-12', 'CB-8801', 'Garrison Steel'),
(30, 'Wall Repair Kit', 'New', 24, '848-01-02', 'WR-2561', 'Utopia Tools'),
(31, 'Fire Bomb', 'Good', 2, '850-01-11', 'FB-1111', 'Scout Workshop'),
(32, 'Titan Net', 'Good', 3, '850-01-10', 'TN-0031', 'Research Lab'),
(33, 'Survey Map Set', 'New', 3, '850-01-10', 'MAP-2271', 'Survey Corps HQ'),
(34, 'Beacon Device', 'Good', 3, '850-01-10', 'BC-7710', 'Survey Tech'),
(35, 'Cargo Loader', 'Good', 5, '850-01-10', 'CL-0091', 'Wall Sina Iron'),
(36, 'Anti-Titan Cannon', 'Good', 12, '849-12-12', 'ATC-8891', 'Garrison Steel'),
(37, 'Smoke Grenade', 'Good', 14, '849-12-12', 'SG-2111', 'Garrison Steel'),
(38, 'Food Containers', 'New', 23, '849-11-01', 'FC-8821', 'Mitras Supplies'),
(39, 'Survey Binoculars', 'Good', 3, '850-01-10', 'SB-5512', 'Survey Corps HQ'),
(40, 'Combat Boots', 'Worn', 4, '850-01-03', 'CB-0012', 'Mitras Forge');

-- ============================================
-- 14. Insert Casualties (15)
-- ============================================
INSERT INTO CASUALTY (CasualtyID, SoldierID, Date, Cause, Location, WitnessID)
VALUES
(1, 7, '850-01-07', 'Killed by Marley artillery', 'Liberio Arena', 1),
(2, 10, '845-03-03', 'Killed during Trost breach', 'Trost Gate', 11),
(3, 11, '845-03-03', 'Killed defending civilians', 'Trost Gate', 14),
(4, 13, '845-03-03', 'Crushed by abnormal Titan', 'Trost Inner Wall', 12),
(5, 24, '847-03-18', 'Killed on old Survey Route B', 'Route B', 6),
(6, 20, '846-09-09', 'Killed investigating Ragako', 'Ragako', 8),
(7, 27, '846-04-11', 'Killed scouting Ragako Titans', 'Ragako Church', 6),
(8, 9, '841-02-03', 'Killed in battle', 'Wall Rose', 4),
(9, 26, '845-03-02', 'Killed during Wall Maria breach', 'Shiganshina', 1),
(10, 8, '850-01-17', 'Died in Final mission', 'Shiganshina', 2),
(11, 29, '848-01-01', 'Killed by corrupt Military Police', 'Mitras', 30),
(12, 25, '849-01-10', 'Killed during training exercise', 'Mitras', 28),
(13, 6, '850-01-20', 'Killed during Stohess operation', 'Stohess', 2),
(14, 5, '847-06-15', 'Killed capturing Female Titan', 'Forest of Giant Trees', 4),
(15, 12, '850-06-11', 'Killed in Wall Rose collapse', 'Trost District', 14);

-- ============================================
-- 15. Insert Supply Requests (20)
-- ============================================
INSERT INTO SUPPLY_REQUEST (RequestID, RequesterID, ItemType, Quantity, Urgency, Status, DateRequested)
VALUES
(1, 1, 'Blades', 20, 'High', 'Approved', '850-01-10'),
(2, 2, 'Gas Canisters', 10, 'High', 'Delivered', '850-01-10'),
(3, 3, 'Maps', 3, 'Medium', 'Delivered', '850-01-11'),
(4, 5, 'Food Rations', 50, 'Medium', 'Pending', '850-01-12'),
(5, 24, 'Medical Kits', 15, 'Critical', 'Approved', '849-12-15'),
(6, 14, 'Signal Flares', 12, 'High', 'Delivered', '850-01-19'),
(7, 21, 'Training Weapons', 25, 'Medium', 'Delivered', '851-01-05'),
(8, 28, 'Repair Tools', 10, 'Low', 'Delivered', '848-05-02'),
(9, 12, 'Armor Plates', 8, 'High', 'Pending', '849-12-12'),
(10, 23, 'Surgical Equipment', 4, 'Critical', 'Delivered', '849-11-02'),
(11, 5, 'Rope Coils', 6, 'Medium', 'Approved', '850-01-10'),
(12, 1, 'Explosive Charges', 2, 'High', 'Approved', '850-01-17'),
(13, 3, 'Fuel', 20, 'Medium', 'Pending', '850-01-10'),
(14, 2, 'Scouting Kits', 10, 'High', 'Pending', '850-01-09'),
(15, 14, 'Cannon Shells', 20, 'Critical', 'Approved', '850-01-20'),
(16, 19, 'Ammunition', 40, 'High', 'Delivered', '847-12-11'),
(17, 23, 'Bandages', 100, 'Medium', 'Delivered', '849-11-10'),
(18, 3, 'Survey Flags', 12, 'Low', 'Pending', '850-01-10'),
(19, 5, 'Water Barrels', 3, 'Medium', 'Delivered', '850-01-12'),
(20, 28, 'Wooden Boards', 20, 'Medium', 'Delivered', '848-05-03');

-- ============================================
-- 16. SOLDIER_MISSION (50+ realistic entries)
-- ============================================
INSERT INTO SOLDIER_MISSION (SoldierID, MissionID, Role, PerformanceRating)
VALUES
(1, 1, 'Frontline Attacker', 0.93),
(2, 1, 'Close Combat Support', 0.95),
(3, 1, 'Strategic Analyst', 0.90),
(4, 1, 'Squad Captain', 0.99),
(5, 1, 'Scout Rider', 0.77),
(6, 1, 'Supply Runner', 0.81),
(7, 1, 'Archer Support', 0.70),
(1, 2, 'New Recruit Attacker', 0.61),
(2, 2, 'Defensive Combat', 0.67),
(10, 2, 'Cadet Defender', 0.45),
(11, 2, 'Garrison Guard', 0.52),
(14, 2, 'Garrison Sniper', 0.73),
(4, 3, 'Capture Commander', 0.88),
(2, 3, 'Combat Escort', 0.91),
(5, 3, 'Decoy Rider', 0.62),
(7, 3, 'Bow Support', 0.66),
(8, 4, 'Investigation Lead', 0.93),
(20, 4, 'Support Engineer', 0.80),
(27, 4, 'Scout Analyst', 0.75),
(24, 4, 'Medic Support', 0.78),
(12, 5, 'Perimeter Commander', 0.86),
(14, 5, 'Wall Sniper', 0.82),
(28, 5, 'Instructor Support', 0.70),
(24, 5, 'Support Cook', 0.63),
(5, 5, 'Recon Rider', 0.78),
(4, 6, 'Assault Commander', 0.99),
(1, 6, 'Attack Titan Carrier', 0.97),
(2, 6, 'Elite Combat', 0.96),
(3, 6, 'Strategic Planner', 0.94),
(18, 6, 'Foreign Liaison', 0.76),
(2, 7, 'Containment Lead', 0.89),
(10, 7, 'Blockade Trooper', 0.42),
(15, 7, 'Guard Support', 0.64),
(3, 7, 'Intel Relay', 0.85),
(19, 8, 'Coastal Scout', 0.81),
(21, 8, 'Sharpshooter', 0.83),
(28, 8, 'Technical Support', 0.72),
(3, 9, 'Paths Analyst', 0.52),
(22, 9, 'Escort Cadet', 0.48),
(5, 9, 'Recon Support', 0.61),
(5, 10, 'Mountain Rider', 0.79),
(14, 10, 'Wall Gunner', 0.80),
(24, 10, 'Cook/Medic', 0.67),
(2, 10, 'Combat Lead', 0.87),
(28, 10, 'Instructor Oversight', 0.75),
(21, 10, 'Cadet Sniper', 0.72),
(23, 10, 'Medical Operator', 0.73),
(19, 6, 'Demolition Expert', 0.84),
(4, 7, 'Field Commander', 0.92),
(1, 7, 'Titan Shifter Support', 0.88);

-- ============================================
-- 17. TITAN_MISSION (40+ entries)
-- ============================================
INSERT INTO TITAN_MISSION (TitanID, MissionID, EncounterLocation, EncounterOutcome)
VALUES
(7, 2, 'Trost Gate', 'Steam blast collapse'),
(6, 2, 'Trost Gate', 'Breached wall'),
(1, 2, 'Trost Streets', 'Neutralized'),
(10, 3, 'Forest Route A', 'Captured temporarily'),
(4, 3, 'Forest Tree Line', 'Evaded capture'),
(3, 4, 'Ragako Outskirts', 'Investigated, confirmed abnormal'),
(15, 4, 'Ragako Farms', 'Sighted but avoided'),
(8, 5, 'Wall Rose Perimeter', 'Driven off'),
(14, 5, 'Utopia Fields', 'Retreated'),
(13, 6, 'Liberio Arena', 'Defeated & acquired'),
(9, 6, 'Liberio Streets', 'Damaged and escaped'),
(5, 6, 'Marley Coast', 'Harassed troops'),
(10, 7, 'Stohess District', 'Contained'),
(2, 7, 'Stohess Alley', 'Neutralized'),
(1, 7, 'Stohess Market', 'Eliminated'),
(8, 8, 'Marley Coast', 'Threw rocks at fleet'),
(14, 8, 'Utopia Fog Fields', 'No engagement'),
(1, 8, 'Coastal Rocks', 'Neutralized'),
(11, 9, 'Paths Realm', 'Observed energy emission'),
(12, 9, 'Paths Realm', 'Temporal event detected'),
(4, 10, 'Mountain Pass Woods', 'Neutralized'),
(15, 10, 'Lowland Forest', 'Fled area'),
(1, 10, 'Hunting Trail', 'Eliminated'),
(7, 1, 'Shiganshina Gate', 'Distracted then defeated'),
(6, 1, 'Wall Maria Breach', 'Repelled'),
(4, 1, 'Inner Streets', 'Avoided soldiers'),
(8, 1, 'Shiganshina Outskirts', 'Harassed formation'),
(12, 1, 'Basement District', 'Critical encounter'),
(13, 1, 'Outer Streets', 'Weapon countered'),
(3, 2, 'Trost Outer Wall', 'Eliminated'),
(2, 1, 'Shiganshina District', 'Killed by soldiers'),
(11, 1, 'Shiganshina Core', 'Coordinate activation'),
(5, 8, 'Marley Harbor', 'Observation only'),
(9, 3, 'Forest Outer Ring', 'Fast pursuit'),
(10, 1, 'Shiganshina Square', 'Hardening demonstrated'),
(6, 5, 'Wall Rose Outer Ring', 'Charge repelled'),
(7, 5, 'Wall Rose District', 'Steam attack'),
(3, 5, 'Wall Rose Territory', 'Abnormal behavior'),
(14, 3, 'Forest Edge', 'Wandering observed'),
(15, 5, 'Wall Rose Farmland', 'Minimal threat');

-- ============================================
-- 18. REPORT_TITAN (30+ links)
-- ============================================
INSERT INTO REPORT_TITAN (ReportID, TitanID)
VALUES
(1, 8),
(1, 14),
(2, 3),
(2, 15),
(3, 10),
(3, 4),
(4, 7),
(4, 6),
(5, 14),
(6, 8),
(7, 11),
(7, 12),
(8, 9),
(9, 13),
(10, 3),
(10, 1),
(11, 5),
(12, 10),
(13, 15),
(14, 3),
(14, 4),
(15, 11),
(15, 12),
(3, 1),
(6, 3),
(9, 5),
(12, 2),
(5, 1),
(1, 15),
(2, 14);

-- ============================================
-- 19. N-ARY: MISSION–TERRITORY–WALL–TITAN
-- ============================================
INSERT INTO MISSION_TERRITORY_WALL_TITAN
(MissionID, TerritoryID, WallID, TitanID, ThreatDensity, MissionOutcome, WallDamage)
VALUES
(1, 1, 1, 12, 9.8, 'Basement Secured', 'Severe'),
(1, 1, 1, 7, 9.2, 'Gate Secured', 'Critical'),
(2, 2, 2, 7, 6.7, 'Wall Defended', 'Moderate'),
(2, 2, 2, 6, 6.5, 'Breach Stopped', 'Extreme'),
(3, 3, 3, 10, 4.4, 'Capture Failed', 'None'),
(3, 3, 3, 4, 4.5, 'Engagement Lost', 'None'),
(4, 9, 1, 3, 7.4, 'Cause Confirmed', 'Low'),
(4, 9, 1, 15, 7.0, 'Avoided Engagement', 'None'),
(5, 2, 2, 8, 6.2, 'Perimeter Secured', 'Minor'),
(5, 6, 3, 14, 3.4, 'Farms Protected', 'None'),
(6, 10, 5, 13, 0.0, 'Hammer Retrieved', 'None'),
(6, 10, 5, 9, 0.0, 'Combat Damage', 'None'),
(7, 7, 4, 10, 0.3, 'Contained Titan', 'Minimal'),
(7, 7, 4, 1, 0.3, 'Neutralized Threat', 'Minimal'),
(8, 10, 5, 5, 0.0, 'Fleet Protected', 'None'),
(8, 10, 5, 8, 0.0, 'Engaged From Distance', 'None'),
(10, 15, 3, 4, 0.8, 'Sweep Succeeded', 'None'),
(10, 19, 2, 1, 3.1, 'Trail Cleared', 'Minor'),
(1, 1, 1, 6, 9.5, 'Armored Titan Encounter', 'Extreme'),
(5, 2, 2, 3, 6.0, 'Abnormal Behavior Noted', 'Minor');

-- ============================================
-- 20. N-ARY: SUPPLY_REQUEST–MISSION–SOLDIER–TERRITORY
-- ============================================
INSERT INTO SUPPLY_REQUEST_LINK
(RequestID, MissionID, SoldierID, TerritoryID, QuantityDelivered, DeliveryStatus)
VALUES
(1, 1, 1, 1, 20, 'Delivered'),
(2, 1, 2, 1, 10, 'Delivered'),
(3, 1, 3, 1, 3, 'Delivered'),
(5, 4, 24, 9, 15, 'Delivered'),
(6, 7, 14, 7, 12, 'Delivered'),
(7, 8, 21, 10, 25, 'Delivered'),
(9, 5, 12, 2, 8, 'Delivered'),
(11, 10, 5, 15, 6, 'Delivered'),
(12, 1, 1, 1, 2, 'Delivered'),
(14, 7, 2, 7, 10, 'Delivered'),
(15, 7, 14, 7, 20, 'Delivered'),
(16, 8, 19, 10, 40, 'Delivered'),
(17, 4, 23, 9, 100, 'Delivered'),
(18, 9, 3, 12, 12, 'Failed'),
(19, 10, 5, 15, 3, 'Delivered'),
(20, 10, 28, 19, 20, 'Delivered'),
(4, 3, 5, 3, 50, 'Pending'),
(8, 8, 28, 10, 10, 'Delivered'),
(10, 5, 23, 2, 4, 'Delivered'),
(13, 6, 3, 10, 20, 'Pending');