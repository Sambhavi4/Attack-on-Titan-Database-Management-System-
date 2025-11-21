-- ======================================================
-- Attack on Titan Mini World Database (Phase 4)
-- schema.sql
-- ======================================================

DROP DATABASE IF EXISTS aot_world;
CREATE DATABASE aot_world;
USE aot_world;

-- ============================================
-- SQUAD
-- ============================================
CREATE TABLE SQUAD (
    SquadID INT AUTO_INCREMENT PRIMARY KEY,
    SquadName VARCHAR(100) NOT NULL UNIQUE,
    LeaderID INT NULL,
    Formation VARCHAR(50),
    Specialty VARCHAR(100),
    EstablishedDate DATE
);

-- ============================================
-- SOLDIER
-- ============================================
CREATE TABLE SOLDIER (
    SoldierID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Age INT CHECK (Age >= 15 AND Age <= 80),
    Branch ENUM('Scout Regiment','Garrison','Military Police','Cadet Corps') NOT NULL,
    `Rank` VARCHAR(50),
    `Status` ENUM('Active','Injured','Deceased','Missing','Retired') NOT NULL,
    HomeDistrict VARCHAR(100),
    EnlistmentDate DATE,
    Street VARCHAR(100),
    District VARCHAR(100),
    City VARCHAR(100),
    SquadID INT,
    FOREIGN KEY (SquadID) REFERENCES SQUAD(SquadID)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- Update SQUAD foreign key after SOLDIER table exists
ALTER TABLE SQUAD
ADD CONSTRAINT fk_squad_leader
FOREIGN KEY (LeaderID) REFERENCES SOLDIER(SoldierID)
    ON UPDATE CASCADE ON DELETE SET NULL;

-- ============================================
-- SQUAD_MEMBER
-- ============================================
CREATE TABLE SQUAD_MEMBER (
    SquadID INT,
    SoldierID INT,
    RoleInSquad VARCHAR(100),
    PRIMARY KEY (SquadID, SoldierID),
    FOREIGN KEY (SquadID) REFERENCES SQUAD(SquadID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (SoldierID) REFERENCES SOLDIER(SoldierID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ============================================
-- TITAN
-- ============================================
CREATE TABLE TITAN (
    TitanID INT AUTO_INCREMENT PRIMARY KEY,
    TitanType VARCHAR(100) NOT NULL,
    Height DECIMAL(5,2),
    Location VARCHAR(100),
    ThreatLevel ENUM('Low','Moderate','High','Extreme') NOT NULL,
    Classification VARCHAR(100),
    FirstSighted DATE
);

-- ============================================
-- TITAN_ABILITIES
-- ============================================
CREATE TABLE TITAN_ABILITIES (
    TitanID INT,
    Ability VARCHAR(255),
    PRIMARY KEY (TitanID, Ability),
    FOREIGN KEY (TitanID) REFERENCES TITAN(TitanID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ============================================
-- MISSION
-- ============================================
CREATE TABLE MISSION (
    MissionID INT AUTO_INCREMENT PRIMARY KEY,
    MissionName VARCHAR(150) NOT NULL,
    Date DATE,
    Objective TEXT,
    CommanderID INT,
    Status ENUM('Planned','Active','Completed','Failed'),
    SuccessRating DECIMAL(4,2),
    FOREIGN KEY (CommanderID) REFERENCES SOLDIER(SoldierID)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- ============================================
-- EQUIPMENT
-- ============================================
CREATE TABLE EQUIPMENT (
    EquipmentID INT AUTO_INCREMENT PRIMARY KEY,
    Type VARCHAR(100),
    `Condition` ENUM('New','Good','Worn','Damaged','Unusable'),
    AssignedTo INT,
    MaintenanceDate DATE,
    SerialNumber VARCHAR(100) UNIQUE,
    Manufacturer VARCHAR(100),
    FOREIGN KEY (AssignedTo) REFERENCES SOLDIER(SoldierID)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- ============================================
-- INTELLIGENCE_REPORT
-- ============================================
CREATE TABLE INTELLIGENCE_REPORT (
    ReportID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(150),
    Date DATE,
    ReporterID INT,
    Classification ENUM('Low','Medium','High','Top Secret'),
    Content TEXT,
    Reliability DECIMAL(3,2),
    FOREIGN KEY (ReporterID) REFERENCES SOLDIER(SoldierID)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- ============================================
-- CASUALTY
-- ============================================
CREATE TABLE CASUALTY (
    CasualtyID INT AUTO_INCREMENT PRIMARY KEY,
    SoldierID INT NOT NULL,
    Date DATE,
    Cause TEXT,
    Location VARCHAR(100),
    WitnessID INT,
    FOREIGN KEY (SoldierID) REFERENCES SOLDIER(SoldierID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (WitnessID) REFERENCES SOLDIER(SoldierID)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- ============================================
-- FORMATION_POSITION
-- ============================================
CREATE TABLE FORMATION_POSITION (
    PositionID INT AUTO_INCREMENT PRIMARY KEY,
    SquadID INT,
    SoldierID INT,
    Role VARCHAR(100),
    SignalResponsibility VARCHAR(100),
    Assignment VARCHAR(100),
    FOREIGN KEY (SquadID) REFERENCES SQUAD(SquadID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (SoldierID) REFERENCES SOLDIER(SoldierID)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- ============================================
-- SUPPLY_REQUEST
-- ============================================
CREATE TABLE SUPPLY_REQUEST (
    RequestID INT AUTO_INCREMENT PRIMARY KEY,
    RequesterID INT,
    ItemType VARCHAR(100),
    Quantity INT,
    Urgency ENUM('Low','Medium','High','Critical'),
    Status ENUM('Pending','Approved','Delivered','Rejected'),
    DateRequested DATE,
    FOREIGN KEY (RequesterID) REFERENCES SOLDIER(SoldierID)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- ============================================
-- TITAN_BEHAVIOR
-- ============================================
CREATE TABLE TITAN_BEHAVIOR (
    BehaviorID INT AUTO_INCREMENT PRIMARY KEY,
    TitanID INT,
    ObservedBehavior TEXT,
    Time DATETIME,
    WeatherConditions VARCHAR(100),
    ObserverReportID INT,
    FOREIGN KEY (TitanID) REFERENCES TITAN(TitanID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (ObserverReportID) REFERENCES INTELLIGENCE_REPORT(ReportID)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- ============================================
-- TERRITORY
-- ============================================
CREATE TABLE TERRITORY (
    TerritoryID INT AUTO_INCREMENT PRIMARY KEY,
    RegionName VARCHAR(100),
    ControlStatus ENUM('Secure','Contested','Lost'),
    TitanDensity DECIMAL(4,2),
    Explored BOOLEAN,
    RiskLevel ENUM('Low','Medium','High','Critical')
);

-- ============================================
-- TERRITORY_RESOURCES
-- ============================================
CREATE TABLE TERRITORY_RESOURCES (
    TerritoryID INT,
    Resource VARCHAR(100),
    PRIMARY KEY (TerritoryID, Resource),
    FOREIGN KEY (TerritoryID) REFERENCES TERRITORY(TerritoryID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ============================================
-- WALL
-- ============================================
CREATE TABLE WALL (
    WallID INT AUTO_INCREMENT PRIMARY KEY,
    WallName VARCHAR(100),
    District VARCHAR(100),
    IntegrityStatus DECIMAL(5,2),
    LastInspection DATE,
    Thickness DECIMAL(5,2)
);

-- ============================================
-- WALL_GUARD_ASSIGNMENTS
-- ============================================
CREATE TABLE WALL_GUARD_ASSIGNMENTS (
    WallID INT,
    GuardSoldierID INT,
    AssignmentDate DATE,
    PRIMARY KEY (WallID, GuardSoldierID, AssignmentDate),
    FOREIGN KEY (WallID) REFERENCES WALL(WallID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (GuardSoldierID) REFERENCES SOLDIER(SoldierID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ============================================
-- RELATIONSHIP: SOLDIER ↔ MISSION (M:N)
-- ============================================
CREATE TABLE SOLDIER_MISSION (
    SoldierID INT,
    MissionID INT,
    Role VARCHAR(100),
    PerformanceRating DECIMAL(4,2),
    PRIMARY KEY (SoldierID, MissionID),
    FOREIGN KEY (SoldierID) REFERENCES SOLDIER(SoldierID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (MissionID) REFERENCES MISSION(MissionID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ============================================
-- RELATIONSHIP: TITAN ↔ MISSION (M:N)
-- ============================================
CREATE TABLE TITAN_MISSION (
    TitanID INT,
    MissionID INT,
    EncounterLocation VARCHAR(100),
    EncounterOutcome VARCHAR(255),
    PRIMARY KEY (TitanID, MissionID),
    FOREIGN KEY (TitanID) REFERENCES TITAN(TitanID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (MissionID) REFERENCES MISSION(MissionID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ============================================
-- RELATIONSHIP: REPORT ↔ TITAN (M:N)
-- ============================================
CREATE TABLE REPORT_TITAN (
    ReportID INT,
    TitanID INT,
    PRIMARY KEY (ReportID, TitanID),
    FOREIGN KEY (ReportID) REFERENCES INTELLIGENCE_REPORT(ReportID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (TitanID) REFERENCES TITAN(TitanID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ============================================
-- N-ARY RELATIONSHIP #1: MISSION–TERRITORY–WALL–TITAN
-- ============================================
CREATE TABLE MISSION_TERRITORY_WALL_TITAN (
    MissionID INT,
    TerritoryID INT,
    WallID INT,
    TitanID INT,
    ThreatDensity DECIMAL(4,2),
    MissionOutcome VARCHAR(255),
    WallDamage VARCHAR(255),
    PRIMARY KEY (MissionID, TerritoryID, WallID, TitanID),
    FOREIGN KEY (MissionID) REFERENCES MISSION(MissionID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (TerritoryID) REFERENCES TERRITORY(TerritoryID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (WallID) REFERENCES WALL(WallID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (TitanID) REFERENCES TITAN(TitanID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ============================================
-- N-ARY RELATIONSHIP #2: SUPPLY_REQUEST–MISSION–SOLDIER–TERRITORY
-- ============================================
CREATE TABLE SUPPLY_REQUEST_LINK (
    RequestID INT,
    MissionID INT,
    SoldierID INT,
    TerritoryID INT,
    QuantityDelivered INT,
    DeliveryStatus ENUM('Pending','Shipped','Delivered','Failed'),
    PRIMARY KEY (RequestID, MissionID, SoldierID, TerritoryID),
    FOREIGN KEY (RequestID) REFERENCES SUPPLY_REQUEST(RequestID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (MissionID) REFERENCES MISSION(MissionID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (SoldierID) REFERENCES SOLDIER(SoldierID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (TerritoryID) REFERENCES TERRITORY(TerritoryID)
        ON UPDATE CASCADE ON DELETE CASCADE
);
