# ================================================================
#  queries.py
#  All READ OPERATIONS for Phase 4 CLI
# ================================================================

from utils import color, print_table, safe_int, divider


# ================================================================
#  1. Squad Strength Report
# ================================================================
def squad_strength(connection):
    print(color.CYAN + "\n[ Squad Strength Report ]" + color.RESET)
    squad_id = safe_int("Enter SquadID: ")

    query = """
        SELECT 
            s.SoldierID,
            CONCAT(s.FirstName, ' ', s.LastName) AS SoldierName,
            s.Rank,
            s.Status,
            sq.SquadName
        FROM SOLDIER s
        JOIN SQUAD sq ON s.SquadID = sq.SquadID
        WHERE s.SquadID = %s;
    """

    with connection.cursor() as cursor:
        cursor.execute(query, (squad_id,))
        rows = cursor.fetchall()

    print_table(rows, title=f"Squad {squad_id} — Personnel Roster")


# ================================================================
#  2. Titan Threat Intelligence
# ================================================================
def titan_threat_for_mission(connection):
    print(color.CYAN + "\n[ Titan Threat Intelligence ]" + color.RESET)
    titan_id = safe_int("Enter TitanID: ")

    query = """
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
    """

    with connection.cursor() as cursor:
        cursor.execute(query, (titan_id,))
        rows = cursor.fetchall()

    print_table(rows, title=f"Titan {titan_id} — Mission Encounter Log")


# ================================================================
#  3. Titan Behavior Timeline
# ================================================================
def titan_behavior_timeline(connection):
    print(color.CYAN + "\n[ Titan Behavior Timeline ]" + color.RESET)
    titan_id = safe_int("Enter TitanID: ")

    query = """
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
    """

    with connection.cursor() as cursor:
        cursor.execute(query, (titan_id,))
        rows = cursor.fetchall()

    print_table(rows, title=f"Titan {titan_id} — Behavior Evolution Timeline")


# ================================================================
#  4. Territory Supply Readiness
# ================================================================
def territory_supply_readiness(connection):
    print(color.CYAN + "\n[ Supply Readiness Dashboard ]" + color.RESET)
    territory_id = safe_int("Enter TerritoryID: ")

    query = """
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
    """

    with connection.cursor() as cursor:
        cursor.execute(query, (territory_id,))
        rows = cursor.fetchall()

    print_table(rows, title=f"Territory {territory_id} — Supply Chain Report")


# ================================================================
#  5. Wall Integrity + Territory Risk Dashboard
# ================================================================
def wall_integrity_dashboard(connection):
    print(color.CYAN + "\n[ Wall Integrity & Risk Dashboard ]" + color.RESET)
    wall_id = safe_int("Enter WallID: ")

    query = """
        SELECT 
            w.WallName,
            w.IntegrityStatus,
            w.LastInspection,
            t.RegionName,
            t.RiskLevel,
            t.TitanDensity
        FROM WALL w
        LEFT JOIN TERRITORY t ON t.District = w.District
        WHERE w.WallID = %s;
    """

    with connection.cursor() as cursor:
        cursor.execute(query, (wall_id,))
        rows = cursor.fetchall()

    print_table(rows, title=f"Wall {wall_id} — Defense Status Overview")


# ================================================================
#  EXTRA FEATURE: Soldier Service Profile
# ================================================================
def soldier_service_profile(connection):
    print(color.PURPLE + "\n[ Soldier Service Profile ]" + color.RESET)
    soldier_id = safe_int("Enter SoldierID: ")

    query = """
        SELECT 
            s.SoldierID,
            CONCAT(s.FirstName, ' ', s.LastName) AS SoldierName,
            s.Rank,
            s.Status,
            s.Branch,
            sq.SquadName
        FROM SOLDIER s
        LEFT JOIN SQUAD sq ON s.SquadID = sq.SquadID
        WHERE s.SoldierID = %s;
    """

    with connection.cursor() as cursor:
        cursor.execute(query, (soldier_id,))
        info = cursor.fetchall()

    print_table(info, title="Basic Soldier Info")

    # mission history
    query2 = """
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
    """

    with connection.cursor() as cursor:
        cursor.execute(query2, (soldier_id,))
        missions = cursor.fetchall()

    print_table(missions, title="Mission History")


# ================================================================
#  EXTRA FEATURE: Titan Danger Analyzer
# ================================================================
def titan_danger_analyzer(connection):
    print(color.PURPLE + "\n[ Titan Danger Analyzer ]" + color.RESET)

    query = """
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
    """

    with connection.cursor() as cursor:
        cursor.execute(query)
        rows = cursor.fetchall()

    print_table(rows, title="Titans Ranked by Threat")


# ================================================================
#  6. Mission Casualty Analysis (Complex Aggregation)
# ================================================================
def mission_casualty_analysis(connection):
    print(color.CYAN + "\n[ Mission Casualty Analysis ]" + color.RESET)
    mission_id = safe_int("Enter MissionID: ")

    query = """
        SELECT 
            c.CasualtyID,
            CONCAT(s.FirstName, ' ', s.LastName) AS SoldierName,
            s.Rank,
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
        GROUP BY c.CasualtyID, s.FirstName, s.LastName, s.Rank, sq.SquadName, c.Date, c.Cause, c.Location, w.FirstName, w.LastName
        ORDER BY c.Date;
    """

    with connection.cursor() as cursor:
        cursor.execute(query, (mission_id,))
        rows = cursor.fetchall()

    if not rows:
        print(color.YELLOW + f"No casualties recorded for Mission {mission_id}." + color.RESET)
        return

    # Calculate summary statistics
    summary_query = """
        SELECT 
            COUNT(DISTINCT c.CasualtyID) as TotalCasualties
        FROM CASUALTY c
        JOIN SOLDIER_MISSION sm ON c.SoldierID = sm.SoldierID
        WHERE sm.MissionID = %s;
    """

    with connection.cursor() as cursor:
        cursor.execute(summary_query, (mission_id,))
        summary = cursor.fetchone()

    print_table(rows, title=f"Mission {mission_id} — Casualty Report")
    
    print(f"\n{color.RED}━━━ CASUALTY SUMMARY ━━━{color.RESET}")
    print(f"  Total Casualties: {summary[0]}")


# ================================================================
#  7. Elite Soldier Rankings (Subquery + Aggregation)
# ================================================================
def elite_soldier_rankings(connection):
    print(color.CYAN + "\n[ Elite Soldier Rankings - Top Performers ]" + color.RESET)
    
    limit = safe_int("How many top soldiers to display? [default: 10]: ", default=10)

    query = """
        SELECT 
            s.SoldierID,
            CONCAT(s.FirstName, ' ', s.LastName) AS SoldierName,
            s.Rank,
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
        GROUP BY s.SoldierID, s.FirstName, s.LastName, s.Rank, sq.SquadName
        HAVING COUNT(DISTINCT sm.MissionID) > 0
        ORDER BY AvgPerformance DESC, TotalMissions DESC
        LIMIT %s;
    """

    with connection.cursor() as cursor:
        cursor.execute(query, (limit,))
        rows = cursor.fetchall()

    if not rows:
        print(color.YELLOW + "No active soldiers with mission history found." + color.RESET)
        return

    print_table(rows, title=f"Top {limit} Elite Soldiers")


# ================================================================
#  8. Territory Threat Assessment (Multi-Join + Aggregation)
# ================================================================
def territory_threat_assessment(connection):
    print(color.CYAN + "\n[ Territory Threat Assessment & Resource Analysis ]" + color.RESET)
    
    query = """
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
    """

    with connection.cursor() as cursor:
        cursor.execute(query)
        rows = cursor.fetchall()

    if not rows:
        print(color.YELLOW + "No territory data available." + color.RESET)
        return

    print_table(rows, title="Territory Strategic Assessment")
    
    print(f"\n{color.YELLOW}Legend:{color.RESET}")
    print(f"  {color.RED}CRITICAL{color.RESET} = 10+ titan encounters")
    print(f"  {color.YELLOW}HIGH{color.RESET} = 5-9 titan encounters")
    print(f"  {color.CYAN}MODERATE{color.RESET} = 2-4 titan encounters")
    print(f"  {color.GREEN}LOW{color.RESET} = 0-1 titan encounters")
