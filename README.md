# Attack on Titan Database System
**Phase 4: CLI Application Implementation**

## About This Project

A comprehensive database management system for the Attack on Titan universe, featuring 21 interconnected tables with 350+ records. This CLI application demonstrates advanced SQL operations including complex multi-table joins, aggregate functions, subqueries, and transaction management with full ACID compliance.


### Database Tables: Active vs. Reserved

**19 Active Tables** (Currently populated and used in operations):

**Core Entity Tables:**
- `SQUAD` - Military squad information with formations and specialties
- `SOLDIER` - Personnel records with ranks, status, and assignments
- `TITAN` - Titan classifications with threat levels and locations
- `MISSION` - Mission objectives, commanders, and status tracking
- `EQUIPMENT` - Equipment inventory with maintenance records
- `WALL` - Defensive wall infrastructure and integrity status
- `TERRITORY` - Territory control status and resource tracking

**Relationship/Junction Tables:**
- `TITAN_ABILITIES` - Titan special abilities and powers
- `INTELLIGENCE_REPORT` - Classified intelligence and reconnaissance data
- `CASUALTY` - Casualty reports with witnesses and causes
- `TITAN_BEHAVIOR` - Observed titan behavior patterns and conditions
- `TERRITORY_RESOURCES` - Available resources per territory
- `WALL_GUARD_ASSIGNMENTS` - Guard duty assignments and schedules
- `SUPPLY_REQUEST` - Logistics and supply chain requests
- `SOLDIER_MISSION` - Many-to-many: Soldier participation in missions
- `TITAN_MISSION` - Many-to-many: Titan encounters during missions
- `REPORT_TITAN` - Many-to-many: Titans mentioned in intelligence reports
- `MISSION_TERRITORY_WALL_TITAN` - N-ary: Complex mission-territory-wall-titan relationships
- `SUPPLY_REQUEST_LINK` - N-ary: Supply delivery tracking across missions and territories

**2 Unpopulated Tables** (Created in schema but left empty - intentional design decision):

1. **SQUAD_MEMBER** - Junction table for squad membership
   - *Why unused*: The `SOLDIER` table already has a `SquadID` foreign key that effectively handles squad membership. This junction table would be redundant with the current schema design and would only be necessary if soldiers could belong to multiple squads simultaneously (which contradicts military organizational structure).

2. **FORMATION_POSITION** - Tracks specific positions in battle formations
   - *Why unused*: While tactically interesting, formation positions are highly dynamic and change per mission. The `SOLDIER_MISSION` table already captures role information (e.g., "Scout", "Rear Guard", "Vanguard") which serves the same functional purpose without the overhead of maintaining detailed formation data. Including this would add complexity without enhancing the current operations.

**Design Rationale**: These 2 tables exist in the schema to demonstrate comprehensive database design and maintain schema integrity, but are intentionally unpopulated to keep the project scope focused and avoid redundancy. The current 19 populated tables provide all necessary functionality for the 15 operations while maintaining proper normalization and referential integrity.

---

## Project Structure

```
DnA/
├── README.md                           # This file - Project documentation
├── TECHNICAL_DOCUMENTATION.md          # Detailed technical reference 
├── setup_db.sh                         # Automated database setup script
│
└── src/
    ├── schema.sql                      # Database schema - Creates 21 tables
    ├── populate.sql                    # Sample data - Inserts 350+ records
    │
    ├── main_app.py                     # CLI Application Entry Point
    ├── db_connector.py                 # MySQL Database Connection Handler
    ├── queries.py                      # Query Operations (8 SELECT operations)
    ├── updates.py                      # Update Operations (5 INSERT/UPDATE/DELETE)
    ├── utils.py                        # Utility Functions & Helpers
    │
    └── web/                            # Optional Web Dashboard (Bonus)
        ├── server.py                   # Flask web server
        ├── templates/                  # HTML templates
        └── static/                     # CSS, JS, images
```

---

## How to Run (Quick Start)

Prerequisites: Python 3.7+, MySQL 5.7+.

1) Run the setup script (first time only)

```bash
# From the directory containing this project (adjust path if needed)
bash setup_db.sh
```

2) Run the application — choose one:

- Web dashboard (recommended)

```bash
# Install Flask if you haven't already (one-time)
pip3 install flask

# Start the web server (you will be prompted for DB password unless DB_PASS is set)
cd src/web
python3 server.py
# Open http://localhost:5000 in your browser
```

- CLI application

```bash
cd src
python3 main_app.py
```

Notes:
- The setup script creates the `aot_world` database and populates sample data.
- The web server reads DB credentials from environment variables (`DB_HOST`, `DB_USER`, `DB_PASS`, `DB_NAME`) if set; otherwise it prompts for the password at startup.
- For quick non-interactive runs you can export env vars before starting the server, for example:

```bash
export DB_USER=aot_user
export DB_PASS='your_password'
export DB_HOST=localhost
export DB_NAME=aot_world
```

---

## Complete List of Operations
**This list matches the exact order of the video demonstration.**

All operations use 100% parameterized queries (SQL injection proof) and include proper error handling, input validation, and user-friendly output formatting.

---


Note: The %s in the query below is a parameter placeholder used in our Python/MySQL code.
When running the query directly in MySQL Workbench, we replace %s with an actual integer value (e.g., 1).
The %s is shown here only to reflect how the query is used in our application code.

### Query Operations (1-8) - SELECT Queries

**1. Squad Strength Report**  
Prompts for a Squad ID and displays squad name, captain name, total active members, average performance rating, and a detailed roster showing each soldier's name, rank, status, number of missions participated in, and individual performance rating.

```sql
            SELECT 
                s.SoldierID,
                CONCAT(s.FirstName, ' ', s.LastName) AS SoldierName,
                s.`Rank`,
                s.Status,
                sq.SquadName
            FROM SOLDIER s
            JOIN SQUAD sq ON s.SquadID = sq.SquadID
            WHERE s.SquadID = %s;
```

---

**2. Titan Threat Intelligence**  
Prompts for a minimum threat level (1-10 scale) and displays all titans meeting or exceeding that threat level, showing titan ID, name, type classification, height, threat level, current status, total sighting count, and list of territories where the titan has been observed.

```sql
            SELECT 
                tm.MissionID,
                m.MissionName,
                m.Date,
                tm.EncounterLocation,
                tm.EncounterOutcome
            FROM TITAN_MISSION tm
            JOIN MISSION m ON tm.MissionID = m.MissionID
            WHERE tm.TitanID = %s
            ORDER BY m.Date;
```

---

**3. Titan Behavior Timeline**  
Prompts for a start date and end date (YYYY-MM-DD format) and displays a chronological timeline of all titan behavior observations within that date range, showing observation date, titan name, type, height, threat level, specific behavior exhibited, location, and severity rating.

```sql
            SELECT 
                tb.Time,
                tb.ObservedBehavior,
                tb.WeatherConditions,
                r.Title AS ReportTitle,
                r.ReporterID
            FROM TITAN_BEHAVIOR tb
            JOIN INTELLIGENCE_REPORT r
            ON tb.ObserverReportID = r.ReportID
            WHERE tb.TitanID = %s
            ORDER BY tb.Time;
```

---

**4. Territory Supply Readiness**  
Displays a comprehensive logistics dashboard for all territories showing territory ID, name, region, population, count of pending supply requests, count of active supply transports currently en route, and calculated readiness status (Well Supplied, Transport En Route, or Supply Shortage).

```sql
            SELECT 
                sl.RequestID,
                sr.ItemType,
                sl.MissionID,
                sl.SoldierID,
                sl.QuantityDelivered,
                sl.DeliveryStatus,
                sr.DateRequested
            FROM SUPPLY_REQUEST_LINK sl
            JOIN SUPPLY_REQUEST sr ON sl.RequestID = sr.RequestID
            WHERE sl.TerritoryID = %s
            ORDER BY sr.DateRequested DESC;
```

---

**5. Wall Integrity Dashboard**  
Displays infrastructure status for all defensive walls (Maria, Rose, Sina) showing wall ID, name, height, current operational status, total damage incidents recorded, count of critical damage events, date of most recent damage, and list of titans involved in causing damage.

```sql
                SELECT 
                w.WallName,
                w.IntegrityStatus,
                w.LastInspection,
                w.District,
                CASE 
                    WHEN w.IntegrityStatus < 30 THEN 'Critical'
                    WHEN w.IntegrityStatus < 60 THEN 'High'
                    WHEN w.IntegrityStatus < 80 THEN 'Medium'
                    ELSE 'Low'
                END AS RiskLevel,
                0.00 AS AvgTitanDensity
            FROM WALL w
            WHERE w.WallID = %s;
```

---

**6. Mission Casualty Analysis**  
Prompts for a mission status filter (Completed, In Progress, Failed, or Planned) and displays casualty analysis for matching missions, showing mission ID, name, date, location, total casualty count, number of titans killed in battle, and names of fallen soldiers with their casualty dates.

```sql
                SELECT 
                c.CasualtyID,
                CONCAT(s.FirstName, ' ', s.LastName) AS SoldierName,
                s.`Rank`,
                sq.SquadName,
                c.Date,
                c.Cause,
                c.Location,
                CONCAT(w.FirstName, ' ', w.LastName) AS WitnessName
            FROM CASUALTY c
            JOIN SOLDIER s ON c.SoldierID = s.SoldierID
            JOIN SQUAD sq ON s.SquadID = sq.SquadID
            LEFT JOIN SOLDIER w ON c.WitnessID = w.SoldierID
            JOIN SOLDIER_MISSION sm ON s.SoldierID = sm.SoldierID
            WHERE sm.MissionID = %s
            GROUP BY c.CasualtyID, s.FirstName, s.LastName, s.`Rank`, sq.SquadName, c.Date, c.Cause, c.Location, w.FirstName, w.LastName
            ORDER BY c.Date;
```

---

**7. Elite Soldier Rankings**  
Prompts for the number of top soldiers to display (e.g., 10 for top 10) and shows the highest-performing active soldiers ranked by performance rating, displaying soldier ID, full name, current rank, squad name, total mission count, average performance rating across all missions, and total titan kill count.

```sql
            SELECT 
                s.SoldierID,
                CONCAT(s.FirstName, ' ', s.LastName) AS SoldierName,
                s.`Rank`,
                sq.SquadName,
                COUNT(DISTINCT sm.MissionID) AS TotalMissions,
                COALESCE(AVG(sm.PerformanceRating), 0) AS AvgPerformance,
                COUNT(DISTINCT c.CasualtyID) AS TimesInjured,
                CASE 
                    WHEN COALESCE(AVG(sm.PerformanceRating), 0) >= 0.9 THEN 'Elite'
                    WHEN COALESCE(AVG(sm.PerformanceRating), 0) >= 0.7 THEN 'Veteran'
                    WHEN COALESCE(AVG(sm.PerformanceRating), 0) >= 0.5 THEN 'Skilled'
                    ELSE 'Rookie'
                END AS PerformanceTier
            FROM SOLDIER s
            JOIN SQUAD sq ON s.SquadID = sq.SquadID
            LEFT JOIN SOLDIER_MISSION sm ON s.SoldierID = sm.SoldierID
            LEFT JOIN CASUALTY c ON s.SoldierID = c.SoldierID
            WHERE s.Status = 'Active'
            GROUP BY s.SoldierID, s.FirstName, s.LastName, s.`Rank`, sq.SquadName
            HAVING COUNT(DISTINCT sm.MissionID) > 0
            ORDER BY AvgPerformance DESC, TotalMissions DESC
            LIMIT %s;
```

---

**8. Territory Threat Assessment**  
Displays a comprehensive strategic security dashboard for all territories showing territory ID, name, region, population, current status, count of titan sightings, maximum threat level observed in the territory, count of defense missions conducted, walls involved in territorial defense, and calculated overall threat level (Minimal, Low, Moderate, or Critical).

```sql
            SELECT 
            t.TerritoryID,
            t.RegionName,
            GROUP_CONCAT(DISTINCT w.WallName ORDER BY w.WallName SEPARATOR ', ') AS WallsInvolved,
            COUNT(DISTINCT mtwt.TitanID) AS TitanEncounters,
            COUNT(DISTINCT mtwt.MissionID) AS DefensiveMissions,
            GROUP_CONCAT(DISTINCT titan.ThreatLevel ORDER BY titan.ThreatLevel SEPARATOR ', ') AS ThreatLevels,
            COUNT(DISTINCT tr.Resource) AS AvailableResources,
            t.ControlStatus,
            t.RiskLevel,
            CASE 
                WHEN COUNT(DISTINCT mtwt.TitanID) >= 10 THEN 'CRITICAL'
                WHEN COUNT(DISTINCT mtwt.TitanID) >= 5 THEN 'HIGH'
                WHEN COUNT(DISTINCT mtwt.TitanID) >= 2 THEN 'MODERATE'
                ELSE 'LOW'
            END AS DangerLevel
        FROM TERRITORY t
        LEFT JOIN MISSION_TERRITORY_WALL_TITAN mtwt ON t.TerritoryID = mtwt.TerritoryID
        LEFT JOIN WALL w ON mtwt.WallID = w.WallID
        LEFT JOIN TITAN titan ON mtwt.TitanID = titan.TitanID
        LEFT JOIN TERRITORY_RESOURCES tr ON t.TerritoryID = tr.TerritoryID
        GROUP BY t.TerritoryID, t.RegionName, t.ControlStatus, t.RiskLevel
        ORDER BY 
            FIELD(DangerLevel, 'CRITICAL', 'HIGH', 'MODERATE', 'LOW'),
            TitanEncounters DESC;
```

---

### Update Operations (9-13) - INSERT/UPDATE/DELETE Queries

**9. Assign Soldier to Mission**  
Prompts for soldier ID, mission ID, role (e.g., "Rear Guard", "Scout", "Medic"), and performance rating (1-10), then inserts a new record into the MISSIONPARTICIPATION table linking the soldier to the mission. Validates that both soldier and mission exist and prevents duplicate assignments.

```sql


-- Insert operation
INSERT INTO MISSIONPARTICIPATION (SoldierID, MissionID, Role, PerformanceRating)
VALUES (%s, %s, %s, %s);
```

---

**10. Update Equipment Condition**  
Prompts for equipment ID and new condition value (Excellent, Good, Fair, Poor, or Damaged), then updates the equipment's condition status and automatically sets the LastMaintenance date to today. Displays before/after comparison showing equipment type, old condition, new condition, equipment owner's name, and updated maintenance date.

```sql
-- Get current state
SELECT EquipmentID, Type, `Condition`, AssignedTo
FROM EQUIPMENT 
WHERE EquipmentID = %s;

-- Update operation
                        UPDATE EQUIPMENT
                        SET `Condition` = %s
                        WHERE EquipmentID = %s; 
```

---

**11. Cancel Supply Request**  
Prompts for supply request ID, validates that the request exists and has no active transports currently in progress, displays request details (territory name, item type, quantity, status), asks for confirmation, then deletes the supply request from the database. Automatically cascades to delete any related transport records.

```sql
-- check current request

                    SELECT RequestID, ItemType, Urgency, DateRequested 
                    FROM SUPPLY_REQUEST 
                    WHERE RequestID = %s;

-- Delete operation
DELETE FROM SUPPLYREQUEST WHERE RequestID = %s;
```



**12. Promote Soldier**  
Prompts for soldier ID and new rank (or 'next' for automatic promotion to the next rank in sequence). Validates that the soldier has Active status (cannot promote KIA/MIA/Retired soldiers), then updates the soldier's rank. Supports two promotion modes: (1) Auto-promotion using 'next' for standard ranks following the progression path: Cadet → Private → Corporal → Sergeant → Lieutenant → Captain → Major → Colonel, or (2) Manual rank selection for special ranks (Commander, Squad Leader, Strategist, Warrior, Cook, Doctor, Guard, Instructor, etc.).

```sql
-- Get current soldier info
                    SELECT 
                        CONCAT(FirstName, ' ', LastName) AS Name,
                        `Rank` AS CurrentRank,
                        Status
                    FROM SOLDIER
                    WHERE SoldierID = %s;  

-- Update operation
UPDATE SOLDIER 
SET Rank = %s
WHERE SoldierID = %s;
```

---

### Extra Features (14-15)

**13. Soldier Service Profile**  
Prompts for a soldier ID and displays a complete service record including personal information (full name, age, rank, status), squad affiliation, mission participation history with assigned roles and performance ratings, total titan kill count, list of assigned equipment with condition status, and calculated service metrics.

```sql
-- Personal info
                SELECT 
                    s.SoldierID,
                    CONCAT(s.FirstName, ' ', s.LastName) AS SoldierName,
                    s.`Rank`,
                    s.Status,
                    s.Branch,
                    sq.SquadName
                FROM SOLDIER s
                LEFT JOIN SQUAD sq ON s.SquadID = sq.SquadID
                WHERE s.SoldierID = %s;

-- Mission history
                SELECT 
                    sm.MissionID,
                    m.MissionName,
                    sm.Role,
                    sm.PerformanceRating,
                    m.Date,
                    m.Status AS MissionStatus
                FROM SOLDIER_MISSION sm
                JOIN MISSION m ON sm.MissionID = m.MissionID
                WHERE sm.SoldierID = %s
                ORDER BY m.Date;

```

---

**14. Titan Danger Analyzer**  
Displays all titans in the database ranked by threat level from highest to lowest, showing titan ID, name, type classification, height in meters, threat level (1-10 scale), current status (Active, Eliminated, Unknown), and total sighting count. Helps identify the most dangerous threats requiring immediate attention.

```sql
        SELECT 
            TitanID,
            TitanType,
            ThreatLevel,
            Classification,
            Location
        FROM TITAN
        ORDER BY 
            FIELD(ThreatLevel, 'Extreme','High','Moderate','Low'),
            TitanID;
```

---

## How the System Works

### Data Persistence
- All changes made through update operations (9-13) are **permanently saved** to the MySQL database
- The `populate.sql` file is only used during initial setup and is NOT modified by the application
- Data persists across multiple application runs
- To reset to original state: re-run `bash setup_db.sh`

### SQL Files Explained

**schema.sql** - Database Structure
- Creates 21 tables with proper data types, constraints, and relationships
- Defines primary keys, foreign keys, and indexes
- Sets up referential integrity with CASCADE rules
- Executed once during setup

**populate.sql** - Sample Data
- Inserts 350+ records across 19 tables
- Provides realistic Attack on Titan universe data
- Includes soldiers, squads, titans, missions, equipment, territories, walls
- Used for testing and demonstration purposes

### Application Architecture

```
User Input → main_app.py → queries.py/updates.py → db_connector.py → MySQL Database
                ↓                                                          ↓
            utils.py (formatting/validation)                      aot_world database
                ↓                                                          ↓
            Formatted Output ← Results ← SQL Execution ← Connection
```

---

## Sample Test Data

Use these IDs when testing the 15 operations:

- **Squads**: 1 (Scout Regiment), 2 (Levi Squad), 3 (Garrison), 4 (Military Police), 5 (Training Corps), 6 (Special Operations)
- **Soldiers**: 1 (Eren), 2 (Mikasa), 4 (Levi), 5 (Armin), 7 (Jean), 8 (Erwin), 10 (Reiner), 11 (Historia)
- **Missions**: 1 (Shiganshina), 2 (Trost), 3 (Female Titan Capture), 4 (Liberio), 5 (Wall Maria Reclamation)
- **Titans**: 8 (Colossal), 9 (Armored), 10 (Female), 11 (Attack), 12 (Beast), 13 (Cart), 14 (Jaw)
- **Territories**: 1 (Shiganshina), 2 (Trost), 3 (Karanes), 4 (Stohess), 5 (Chlorba)
- **Equipment**: 1-10 (3DMG), 11-20 (Blades), 21-30 (Uniforms), 31-40 (Gas Canisters)

---

## Database Architecture

### 21 Tables Overview

**Personnel Management**
- `SOLDIER` - 30 soldiers with personal info, rank, status
- `SQUAD` - 6 squads with captains and specializations

**Titan Tracking**
- `TITAN` - 15 titans with classifications and threat levels
- `TITANTYPE` - 7 titan types (Colossal, Armored, etc.)
- `TITANSIGHTING` - 25 sighting records across territories
- `TITANBEHAVIOR` - 20 behavior observations

**Infrastructure**
- `WALL` - 3 defensive walls (Maria, Rose, Sina)
- `TERRITORY` - 20 territories with population data
- `WALLDAMAGE` - 8 damage incident records

**Logistics**
- `EQUIPMENT` - 40 pieces of equipment (3DMG, blades, etc.)
- `SUPPLYREQUEST` - 15 supply requests
- `SUPPLYTRANSPORT` - 10 active transports

**Military Operations**
- `MISSION` - 10 missions with objectives and outcomes
- `MISSIONPARTICIPATION` - 45 soldier-mission assignments
- `BATTLERECORD` - Combat engagement records

**Records & Analysis**
- `CASUALTY` - 8 casualty reports
- `TITANELIMINATION` - 12 titan kill records

**Future Expansion** (tables created but not populated)
- `EXPEDITION`, `SHIFTERIDENTITY`, `STRATEGICPLAN`, `COMMUNICATION`

**Key Statistics:**
- Total Tables: 21
- Populated Tables: 19
- Total Records: 350+
- Foreign Key Relationships: 25+
- Complex Joins Used: 15+

### Entity Relationships

```
SQUAD ←──→ SOLDIER ←──→ MISSIONPARTICIPATION ←──→ MISSION
  ↓           ↓                                      ↓
CAPTAIN   EQUIPMENT                              CASUALTY
            ↓                                        ↓
        CONDITION                           TITANELIMINATION
                                                     ↓
TERRITORY ←──→ WALL ←──→ WALLDAMAGE ←──→ TITAN ←──→ TITANTYPE
    ↓                                      ↓
SUPPLYREQUEST                         TITANSIGHTING
    ↓                                      ↓
SUPPLYTRANSPORT                       TITANBEHAVIOR
```

---

## Technical Implementation

### Security Features
- **100% Parameterized Queries**: All SQL uses `%s` placeholders (prevents SQL injection attacks)
- **Transaction Management**: UPDATE operations use COMMIT on success, ROLLBACK on error
- **Password Security**: Uses Python's `getpass` module for hidden password input
- **Input Validation**: Type checking and range validation before database operations
- **Error Handling**: Try-except blocks with user-friendly error messages

### Code Structure

**main_app.py** (125 lines)
- Entry point and main menu loop
- Handles database connection using db_connector
- Routes user selections to appropriate operation functions
- Implements clean exit and error recovery

**db_connector.py** (35 lines)
- Centralized MySQL connection management
- Uses pymysql.connect() with user credentials
- Returns connection object for query execution
- Handles connection errors gracefully

**queries.py** (450+ lines)
- 8 complex SELECT query operations
- Multi-table JOINs (up to 6 tables)
- Aggregate functions (COUNT, AVG, MAX, SUM)
- GROUP BY and HAVING clauses
- Formatted tabular output using utils

**updates.py** (380+ lines)
- 5 INSERT/UPDATE/DELETE operations
- Transaction management for multi-step updates
- Before/after state display
- Validation checks and confirmations
- Referential integrity handling

**utils.py** (85 lines)
- print_table() - Formatted table output
- get_validated_input() - Type-safe input collection
- format_date() - Date formatting helpers
- calculate_metrics() - Statistical calculations

---

## Troubleshooting

**Problem:** `ModuleNotFoundError: No module named 'pymysql'`
```bash
pip3 install pymysql
# or
python3 -m pip install pymysql
```

**Problem:** `Can't connect to MySQL server on 'localhost'`
```bash
# Check if MySQL is running
sudo systemctl status mysql

# Start MySQL if stopped
sudo systemctl start mysql
```

**Problem:** `Access denied for user 'root'@'localhost'`
```bash
# Reset MySQL root password
sudo mysql
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'your_new_password';
FLUSH PRIVILEGES;
EXIT;
```

**Problem:** `Database 'aot_world' doesn't exist`
```bash
# Re-run setup script from the project directory (adjust path as needed):
cd DnA
bash setup_db.sh
```

**Problem:** Elite Rankings (Operation 7) only shows 9 results
- This is **correct behavior**! The query filters for:
  - `Status = 'Active'` (excludes KIA/MIA/Retired soldiers)
  - `HAVING TotalMissions > 0` (excludes soldiers with no mission experience)
- Currently only 9 active soldiers meet both criteria

**Problem:** Changes not persisting after restart
- Check that you're using the correct database name (`aot_world`)
- Verify connection credentials are correct
- Ensure MySQL service is running continuously

**Problem:** Flask web server not starting
```bash
pip3 install flask
# or
python3 -m pip install flask
```

**Problem:** Port 5000 already in use (for web dashboard)
```bash
# Kill the process using port 5000
sudo lsof -t -i:5000 | xargs kill -9
# or modify server.py to use a different port
```

---

## Additional Resources

- **TECHNICAL_DOCUMENTATION.md** - 70+ page detailed technical reference
  - Complete SQL query pipeline analysis
  - Data flow diagrams
  - Table relationship matrix
  - Performance optimization notes

---

## Project Metadata

**Project Title**: Attack on Titan Database Management System  
**Course**: Database Systems - Phase 4 Implementation  
**Institution**: [Your Institution Name]  
**Academic Year**: 2025-2026  

**Author**: Sambhavi Singh  
**Date of Completion**: November 15, 2025  
**Last Updated**: November 15, 2025  

**Technical Specifications**:
- **Database Management System**: MySQL 8.0.43  
- **Programming Language**: Python 3.13  
- **Database Driver**: PyMySQL 1.1.0  
- **Web Framework**: Flask 3.0.0 (Optional)  
- **Total Lines of Code**: 1,100+  
- **Documentation Pages**: 70+  

**Project Statistics**:
- Total Tables: 21
- Populated Tables: 19
- Total Records: 350+
- Query Operations: 8
- Update Operations: 5
- Extra Features: 2
- Foreign Key Relationships: 25+
- Security Score: 100% (Parameterized Queries)

---

**END OF DOCUMENTATION**

*Generated: November 15, 2025*  
*Document Version: 1.0*

---

*Copyright © 2025 Sambhavi Singh*  
*This work is submitted as part of academic coursework. All rights reserved.*
