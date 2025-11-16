# ================================================================
#  server.py
#  Flask Web Dashboard - Mirrors CLI Operations
#  5 Queries + 3 Updates + 2 Extras
# ================================================================

from flask import Flask, render_template, request, redirect, url_for, flash
import pymysql
import sys
import os

# Add parent directory to path
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from db_connector import get_connection

app = Flask(__name__)
app.secret_key = 'aot_secret_key_2024'

# Database configuration
DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': 'Aaravkhushikaly7284#',
    'database': 'aot_world'
}

def get_db():
    """Get database connection"""
    return get_connection(
        DB_CONFIG['host'],
        DB_CONFIG['user'],
        DB_CONFIG['password'],
        DB_CONFIG['database']
    )


# ================================================================
#  HOME PAGE - Operation Selection
# ================================================================
@app.route('/')
def index():
    """Main dashboard with operation menu (like CLI)"""
    return render_template('index.html')


# ================================================================
#  QUERY 1: Squad Strength Report
# ================================================================
@app.route('/query/squad_strength', methods=['GET', 'POST'])
def squad_strength():
    """Squad Personnel Roster"""
    results = None
    squad_id = None
    
    if request.method == 'POST':
        squad_id = request.form.get('squad_id')
        conn = get_db()
        
        query = """
            SELECT 
                s.SoldierID,
                CONCAT(s.FirstName, ' ', s.LastName) AS SoldierName,
                s.`Rank`,
                s.Status,
                sq.SquadName
            FROM SOLDIER s
            JOIN SQUAD sq ON s.SquadID = sq.SquadID
            WHERE s.SquadID = %s;
        """
        
        with conn.cursor() as cursor:
            cursor.execute(query, (squad_id,))
            results = cursor.fetchall()
        
        conn.close()
    
    return render_template('query_squad_strength.html', results=results, squad_id=squad_id)


# ================================================================
#  QUERY 2: Titan Threat Intelligence
# ================================================================
@app.route('/query/titan_threat', methods=['GET', 'POST'])
def titan_threat():
    """Titan Mission Encounter Log"""
    results = None
    titan_id = None
    
    if request.method == 'POST':
        titan_id = request.form.get('titan_id')
        conn = get_db()
        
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
        
        with conn.cursor() as cursor:
            cursor.execute(query, (titan_id,))
            results = cursor.fetchall()
        
        conn.close()
    
    return render_template('query_titan_threat.html', results=results, titan_id=titan_id)


# ================================================================
#  QUERY 3: Titan Behavior Timeline
# ================================================================
@app.route('/query/titan_behavior', methods=['GET', 'POST'])
def titan_behavior():
    """Titan Behavior Evolution Timeline"""
    results = None
    titan_id = None
    
    if request.method == 'POST':
        titan_id = request.form.get('titan_id')
        conn = get_db()
        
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
        
        with conn.cursor() as cursor:
            cursor.execute(query, (titan_id,))
            results = cursor.fetchall()
        
        conn.close()
    
    return render_template('query_titan_behavior.html', results=results, titan_id=titan_id)


# ================================================================
#  QUERY 4: Territory Supply Readiness
# ================================================================
@app.route('/query/supply_readiness', methods=['GET', 'POST'])
def supply_readiness():
    """Supply Chain Report"""
    results = None
    territory_id = None
    
    if request.method == 'POST':
        territory_id = request.form.get('territory_id')
        conn = get_db()
        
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
        
        with conn.cursor() as cursor:
            cursor.execute(query, (territory_id,))
            results = cursor.fetchall()
        
        conn.close()
    
    return render_template('query_supply_readiness.html', results=results, territory_id=territory_id)


# ================================================================
#  QUERY 5: Wall Integrity Dashboard
# ================================================================
@app.route('/query/wall_integrity', methods=['GET', 'POST'])
def wall_integrity():
    """Wall Defense Status Overview"""
    results = None
    wall_id = None
    
    if request.method == 'POST':
        wall_id = request.form.get('wall_id')
        conn = get_db()
        
        query = """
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
        """
        
        with conn.cursor() as cursor:
            cursor.execute(query, (wall_id,))
            results = cursor.fetchall()
        
        conn.close()
    
    return render_template('query_wall_integrity.html', results=results, wall_id=wall_id)


# ================================================================
#  UPDATE 1: Assign Soldier to Mission (INSERT)
# ================================================================
@app.route('/update/assign_soldier', methods=['GET', 'POST'])
def assign_soldier():
    """Assign Soldier to Mission"""
    if request.method == 'POST':
        soldier_id = request.form.get('soldier_id')
        mission_id = request.form.get('mission_id')
        role = request.form.get('role', 'Soldier')
        rating = request.form.get('rating', 5)
        
        conn = get_db()
        try:
            with conn.cursor() as cursor:
                cursor.execute("""
                    INSERT INTO SOLDIER_MISSION (SoldierID, MissionID, Role, PerformanceRating)
                    VALUES (%s, %s, %s, %s);
                """, (soldier_id, mission_id, role, rating))
            conn.commit()
            flash(f'✔ Soldier {soldier_id} assigned to Mission {mission_id} as {role}!', 'success')
        except Exception as e:
            conn.rollback()
            flash(f'✖ ERROR: {str(e)}', 'error')
        finally:
            conn.close()
        
        return redirect(url_for('assign_soldier'))
    
    return render_template('update_assign_soldier.html')


# ================================================================
#  UPDATE 2: Update Equipment Condition (UPDATE)
# ================================================================
@app.route('/update/equipment_condition', methods=['GET', 'POST'])
def equipment_condition():
    """Update Equipment Condition"""
    current_equipment = None
    
    if request.method == 'POST':
        if 'check' in request.form:
            # Check current status
            equipment_id = request.form.get('equipment_id')
            conn = get_db()
            
            with conn.cursor() as cursor:
                cursor.execute("""
                    SELECT EquipmentID, Type, `Condition`, AssignedTo
                    FROM EQUIPMENT 
                    WHERE EquipmentID = %s;
                """, (equipment_id,))
                current_equipment = cursor.fetchone()
            
            conn.close()
            
            if not current_equipment:
                flash(f'✖ Equipment {equipment_id} not found.', 'error')
        
        elif 'update' in request.form:
            # Update condition
            equipment_id = request.form.get('equipment_id')
            new_condition = request.form.get('new_condition')
            
            conn = get_db()
            try:
                with conn.cursor() as cursor:
                    cursor.execute("""
                        UPDATE EQUIPMENT
                        SET `Condition` = %s
                        WHERE EquipmentID = %s;
                    """, (new_condition, equipment_id))
                conn.commit()
                flash(f'✔ Equipment {equipment_id} condition updated to {new_condition}!', 'success')
            except Exception as e:
                conn.rollback()
                flash(f'✖ ERROR: {str(e)}', 'error')
            finally:
                conn.close()
    
    return render_template('update_equipment.html', current=current_equipment)


# ================================================================
#  UPDATE 3: Cancel Supply Request (DELETE)
# ================================================================
@app.route('/update/cancel_supply', methods=['GET', 'POST'])
def cancel_supply():
    """Cancel Supply Request"""
    current_request = None
    
    if request.method == 'POST':
        if 'check' in request.form:
            # Check current request
            request_id = request.form.get('request_id')
            conn = get_db()
            
            with conn.cursor() as cursor:
                cursor.execute("""
                    SELECT RequestID, ItemType, Urgency, DateRequested 
                    FROM SUPPLY_REQUEST 
                    WHERE RequestID = %s;
                """, (request_id,))
                current_request = cursor.fetchone()
            
            conn.close()
            
            if not current_request:
                flash(f'✖ Supply Request {request_id} not found.', 'error')
        
        elif 'delete' in request.form:
            # Delete request
            request_id = request.form.get('request_id')
            
            conn = get_db()
            try:
                with conn.cursor() as cursor:
                    cursor.execute("DELETE FROM SUPPLY_REQUEST WHERE RequestID = %s;", (request_id,))
                conn.commit()
                flash(f'✔ Supply Request {request_id} cancelled successfully!', 'success')
                current_request = None
            except Exception as e:
                conn.rollback()
                flash(f'✖ ERROR: {str(e)}', 'error')
            finally:
                conn.close()
    
    return render_template('update_cancel_supply.html', current=current_request)


# ================================================================
#  EXTRA: Soldier Service Profile
# ================================================================
@app.route('/extra/soldier_profile', methods=['GET', 'POST'])
def soldier_profile():
    """Soldier Service Profile"""
    soldier_info = None
    mission_history = None
    soldier_id = None
    
    if request.method == 'POST':
        soldier_id = request.form.get('soldier_id')
        conn = get_db()
        
        # Get soldier info
        with conn.cursor() as cursor:
            cursor.execute("""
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
            """, (soldier_id,))
            soldier_info = cursor.fetchone()
            
            # Get mission history
            cursor.execute("""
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
            """, (soldier_id,))
            mission_history = cursor.fetchall()
        
        conn.close()
    
    return render_template('extra_soldier_profile.html', 
                          soldier_info=soldier_info, 
                          mission_history=mission_history,
                          soldier_id=soldier_id)


# ================================================================
#  EXTRA: Titan Danger Analyzer
# ================================================================
@app.route('/extra/titan_analyzer')
def titan_analyzer():
    """Titan Danger Analyzer - All Titans by Threat"""
    conn = get_db()
    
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
    
    with conn.cursor() as cursor:
        cursor.execute(query)
        titans = cursor.fetchall()
    
    conn.close()
    
    return render_template('extra_titan_analyzer.html', titans=titans)


# ================================================================
#  QUERY 6: Mission Casualty Analysis
# ================================================================
@app.route('/query/mission_casualties', methods=['GET', 'POST'])
def mission_casualties():
    """Mission Casualty Report with Statistics"""
    results = None
    summary = None
    mission_id = None
    
    if request.method == 'POST':
        mission_id = request.form.get('mission_id')
        conn = get_db()
        
        query = """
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
        """
        
        summary_query = """
            SELECT 
                COUNT(DISTINCT c.CasualtyID) as TotalCasualties
            FROM CASUALTY c
            JOIN SOLDIER_MISSION sm ON c.SoldierID = sm.SoldierID
            WHERE sm.MissionID = %s;
        """
        
        with conn.cursor() as cursor:
            cursor.execute(query, (mission_id,))
            results = cursor.fetchall()
            
            cursor.execute(summary_query, (mission_id,))
            summary = cursor.fetchone()
        
        conn.close()
    
    return render_template('query_mission_casualties.html', 
                         results=results, summary=summary, mission_id=mission_id)


# ================================================================
#  QUERY 7: Elite Soldier Rankings
# ================================================================
@app.route('/query/elite_rankings', methods=['GET', 'POST'])
def elite_rankings():
    """Top Performing Soldiers"""
    results = None
    limit = 10
    
    if request.method == 'POST':
        limit = int(request.form.get('limit', 10))
        conn = get_db()
        
        query = """
            SELECT 
                s.SoldierID,
                CONCAT(s.FirstName, ' ', s.LastName) AS SoldierName,
                s.`Rank`,
                sq.SquadName,
                COUNT(DISTINCT sm.MissionID) AS TotalMissions,
                COALESCE(AVG(sm.PerformanceRating), 0) AS AvgPerformance,
                COUNT(DISTINCT c.CasualtyID) AS TimesInjured,
                CASE 
                    WHEN COALESCE(AVG(sm.PerformanceRating), 0) >= 9 THEN 'Elite'
                    WHEN COALESCE(AVG(sm.PerformanceRating), 0) >= 7 THEN 'Veteran'
                    WHEN COALESCE(AVG(sm.PerformanceRating), 0) >= 5 THEN 'Skilled'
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
        """
        
        with conn.cursor() as cursor:
            cursor.execute(query, (limit,))
            results = cursor.fetchall()
        
        conn.close()
    
    return render_template('query_elite_rankings.html', results=results, limit=limit)


# ================================================================
#  QUERY 8: Territory Threat Assessment
# ================================================================
@app.route('/query/territory_threat', methods=['GET'])
def territory_threat():
    """Territory Strategic Assessment"""
    conn = get_db()
    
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
    
    with conn.cursor() as cursor:
        cursor.execute(query)
        results = cursor.fetchall()
    
    conn.close()
    
    return render_template('query_territory_threat.html', results=results)


# ================================================================
#  UPDATE 4: Record Casualty
# ================================================================
@app.route('/update/record_casualty', methods=['GET', 'POST'])
def record_casualty():
    """Record New Casualty Report"""
    message = None
    
    if request.method == 'POST':
        soldier_id = request.form.get('soldier_id')
        cause = request.form.get('cause')
        location = request.form.get('location')
        witness_id = request.form.get('witness_id')
        date_reported = request.form.get('date_reported')
        
        if not witness_id or witness_id == '0':
            witness_id = None
        
        conn = get_db()
        
        try:
            insert_query = """
                INSERT INTO CASUALTY (SoldierID, Date, Cause, Location, WitnessID)
                VALUES (%s, %s, %s, %s, %s);
            """
            
            with conn.cursor() as cursor:
                cursor.execute(insert_query, 
                             (soldier_id, date_reported, cause, location, witness_id))
            conn.commit()
            message = f"✔ Casualty recorded successfully for Soldier {soldier_id}."
            
        except Exception as e:
            conn.rollback()
            message = f"✖ ERROR: {str(e)}"
        
        conn.close()
    
    return render_template('update_record_casualty.html', message=message)


# ================================================================
#  UPDATE 5: Promote Soldier
# ================================================================
@app.route('/update/promote_soldier', methods=['GET', 'POST'])
def promote_soldier():
    """Promote Soldier to New Rank"""
    message = None
    soldier_info = None
    
    if request.method == 'POST':
        soldier_id = request.form.get('soldier_id')
        new_rank = request.form.get('new_rank')
        
        if not new_rank:
            message = "✖ New rank is required."
        else:
            conn = get_db()
            
            try:
                # Get current soldier info including status
                check_query = """
                    SELECT 
                        CONCAT(FirstName, ' ', LastName) AS Name,
                        `Rank` AS CurrentRank,
                        Status
                    FROM SOLDIER
                    WHERE SoldierID = %s;
                """
                
                with conn.cursor() as cursor:
                    cursor.execute(check_query, (soldier_id,))
                    soldier_info = cursor.fetchone()
                
                if not soldier_info:
                    message = f"✖ Soldier {soldier_id} not found."
                elif soldier_info['Status'].lower() != 'active':
                    message = f"✖ Cannot promote {soldier_info['Name']} - they are not Active (Status: {soldier_info['Status']})."
                else:
                    # Determine target rank
                    rank_order = ['Cadet','Private','Corporal','Sergeant','Lieutenant','Captain','Major','Colonel']
                    current_rank = soldier_info['CurrentRank']
                    target = new_rank
                    
                    if new_rank.lower() == 'next':
                        if current_rank in rank_order:
                            idx = rank_order.index(current_rank)
                            if idx >= len(rank_order) - 1:
                                message = f"✔ {soldier_info['Name']} is already at top rank ({current_rank})."
                            else:
                                target = rank_order[idx + 1]
                        else:
                            message = f"✖ '{current_rank}' is a special rank. Please select a specific new rank instead of 'next'."
                    
                    # If no error message and target is set, do the update
                    if not message:
                        if target == current_rank:
                            message = f"✔ {soldier_info['Name']} is already ranked {current_rank}."
                        else:
                            update_query = "UPDATE SOLDIER SET `Rank` = %s WHERE SoldierID = %s;"
                            with conn.cursor() as cursor:
                                cursor.execute(update_query, (target, soldier_id))
                            conn.commit()
                            message = f"✔ {soldier_info['Name']} successfully promoted from {current_rank} to {target}!"
                
            except Exception as e:
                conn.rollback()
                message = f"✖ ERROR: {str(e)}"
            
            conn.close()
    
    return render_template('update_promote_soldier.html', message=message, soldier_info=soldier_info)


# ================================================================
#  RUN SERVER
# ================================================================
if __name__ == '__main__':
    print("="*60)
    print("  Attack on Titan - Web Dashboard")
    print("  Mirrors CLI Operations")
    print("="*60)
    print("\n🚀 Starting Flask server...")
    print("📍 Access at: http://localhost:5000")
    print("🛑 Press Ctrl+C to stop\n")
    
    app.run(debug=True, host='0.0.0.0', port=5000)
