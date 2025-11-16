# ================================================================
#  updates.py
#  All WRITE OPERATIONS for Phase 4 CLI
# ================================================================

from utils import color, safe_int, confirm


# ================================================================
#  1. INSERT: Assign Soldier to Mission
# ================================================================
def assign_soldier_to_mission(connection):
    print(color.YELLOW + "\n[ Assign Soldier to Mission ]" + color.RESET)
    
    soldier_id = safe_int("Enter SoldierID: ")
    mission_id = safe_int("Enter MissionID: ")
    
    role = input("Enter Role (e.g., Scout, Defender, Medic): ").strip()
    if not role:
        role = 'Soldier'
    
    rating = safe_int("Enter Performance Rating (0-10): ", default=5)
    
    if not confirm(f"Confirm assignment of Soldier {soldier_id} to Mission {mission_id} as {role}"):
        print(color.RED + "Operation cancelled." + color.RESET)
        return

    insert_query = """
        INSERT INTO SOLDIER_MISSION (SoldierID, MissionID, Role, PerformanceRating)
        VALUES (%s, %s, %s, %s);
    """

    try:
        with connection.cursor() as cursor:
            cursor.execute(insert_query, (soldier_id, mission_id, role, rating))
        connection.commit()
        print(color.GREEN + f"✔ Soldier {soldier_id} assigned to Mission {mission_id} successfully!" + color.RESET)
    except Exception as e:
        connection.rollback()
        print(color.RED + f"✖ ERROR: {e}" + color.RESET)


# ================================================================
#  2. UPDATE: Update Equipment Condition
# ================================================================
def update_equipment_condition(connection):
    print(color.YELLOW + "\n[ Update Equipment Condition ]" + color.RESET)
    
    equipment_id = safe_int("Enter EquipmentID: ")
    
    # show current status
    check_query = "SELECT EquipmentID, EquipmentType, ConditionStatus FROM EQUIPMENT WHERE EquipmentID = %s;"
    with connection.cursor() as cursor:
        cursor.execute(check_query, (equipment_id,))
        current = cursor.fetchone()
    
    if not current:
        print(color.RED + f"✖ Equipment {equipment_id} not found." + color.RESET)
        return
    
    print(f"\nCurrent Status: {current}")
    
    new_condition = input("Enter New Condition (Excellent/Good/Fair/Damaged/Broken): ").strip()
    if not new_condition:
        print(color.RED + "No condition entered. Aborting." + color.RESET)
        return
    
    if not confirm(f"Update Equipment {equipment_id} condition to '{new_condition}'"):
        print(color.RED + "Operation cancelled." + color.RESET)
        return

    update_query = """
        UPDATE EQUIPMENT
        SET ConditionStatus = %s
        WHERE EquipmentID = %s;
    """

    try:
        with connection.cursor() as cursor:
            cursor.execute(update_query, (new_condition, equipment_id))
        connection.commit()
        print(color.GREEN + f"✔ Equipment {equipment_id} condition updated to '{new_condition}'!" + color.RESET)
    except Exception as e:
        connection.rollback()
        print(color.RED + f"✖ ERROR: {e}" + color.RESET)


# ================================================================
#  3. DELETE: Cancel Supply Request
# ================================================================
def cancel_supply_request(connection):
    print(color.YELLOW + "\n[ Cancel Supply Request ]" + color.RESET)
    
    request_id = safe_int("Enter RequestID to cancel: ")
    
    # show current request
    check_query = "SELECT RequestID, ItemType, Urgency, DateRequested FROM SUPPLY_REQUEST WHERE RequestID = %s;"
    with connection.cursor() as cursor:
        cursor.execute(check_query, (request_id,))
        current = cursor.fetchone()
    
    if not current:
        print(color.RED + f"✖ Supply Request {request_id} not found." + color.RESET)
        return
    
    print(f"\nRequest to Cancel: {current}")
    
    if not confirm(f"DELETE Supply Request {request_id} permanently"):
        print(color.RED + "Operation cancelled." + color.RESET)
        return

    delete_query = "DELETE FROM SUPPLY_REQUEST WHERE RequestID = %s;"

    try:
        with connection.cursor() as cursor:
            cursor.execute(delete_query, (request_id,))
        connection.commit()
        print(color.GREEN + f"✔ Supply Request {request_id} deleted successfully!" + color.RESET)
    except Exception as e:
        connection.rollback()
        print(color.RED + f"✖ ERROR: {e}" + color.RESET)


# ================================================================
#  4. INSERT: Record Casualty Report
# ================================================================
def record_casualty(connection):
    print(color.YELLOW + "\n[ Record Casualty Report ]" + color.RESET)
    
    soldier_id = safe_int("Enter SoldierID: ")
    
    # Verify soldier exists
    check_soldier = "SELECT CONCAT(FirstName, ' ', LastName), Rank, Status FROM SOLDIER WHERE SoldierID = %s;"
    with connection.cursor() as cursor:
        cursor.execute(check_soldier, (soldier_id,))
        soldier_info = cursor.fetchone()
    
    if not soldier_info:
        print(color.RED + f"✖ Soldier {soldier_id} not found." + color.RESET)
        return
    
    print(f"\nSoldier: {soldier_info[0]} ({soldier_info[1]}) - Status: {soldier_info[2]}")
    
    cause = input("Enter Cause of Casualty: ").strip()
    if not cause:
        cause = 'Unknown'
    
    location = input("Enter Location: ").strip()
    if not location:
        location = 'Unknown'
    
    witness_id = safe_int("Enter Witness SoldierID (0 for none): ", default=0)
    if witness_id == 0:
        witness_id = None
    
    date_reported = input("Date (YYYY-MM-DD) [default: today]: ").strip()
    if not date_reported:
        from datetime import date
        date_reported = str(date.today())
    
    if not confirm(f"Record casualty for Soldier {soldier_id}"):
        print(color.RED + "Operation cancelled." + color.RESET)
        return

    insert_query = """
        INSERT INTO CASUALTY (SoldierID, Date, Cause, Location, WitnessID)
        VALUES (%s, %s, %s, %s, %s);
    """

    try:
        with connection.cursor() as cursor:
            cursor.execute(insert_query, (soldier_id, date_reported, cause, location, witness_id))
        connection.commit()
        print(color.GREEN + f"✔ Casualty report recorded successfully for Soldier {soldier_id}!" + color.RESET)
    except Exception as e:
        connection.rollback()
        print(color.RED + f"✖ ERROR: {e}" + color.RESET)


# ================================================================
#  5. UPDATE: Promote Soldier
# ================================================================
def promote_soldier(connection):
    print(color.YELLOW + "\n[ Promote Soldier ]" + color.RESET)
    
    soldier_id = safe_int("Enter SoldierID: ")
    
    # Show current soldier info with performance stats
    check_query = """
        SELECT 
            CONCAT(s.FirstName, ' ', s.LastName) AS Name,
            s.Rank,
            sq.SquadName,
            COUNT(sm.MissionID) AS TotalMissions,
            COALESCE(AVG(sm.PerformanceRating), 0) AS AvgPerformance
        FROM SOLDIER s
        JOIN SQUAD sq ON s.SquadID = sq.SquadID
        LEFT JOIN SOLDIER_MISSION sm ON s.SoldierID = sm.SoldierID
        WHERE s.SoldierID = %s
        GROUP BY s.SoldierID, s.FirstName, s.LastName, s.Rank, sq.SquadName;
    """
    
    with connection.cursor() as cursor:
        cursor.execute(check_query, (soldier_id,))
        current = cursor.fetchone()
    
    if not current:
        print(color.RED + f"✖ Soldier {soldier_id} not found." + color.RESET)
        return
    
    name, current_rank, squad, missions, avg_perf = current

    # Verify soldier is Active
    status_check = "SELECT Status FROM SOLDIER WHERE SoldierID = %s;"
    with connection.cursor() as cursor:
        cursor.execute(status_check, (soldier_id,))
        st = cursor.fetchone()

    if not st or st[0].lower() != 'active':
        print(color.RED + f"✖ Cannot promote Soldier {soldier_id} because they are not Active." + color.RESET)
        return
    
    print(f"\n{color.CYAN}Current Profile:{color.RESET}")
    print(f"  Name: {name}")
    print(f"  Rank: {current_rank}")
    print(f"  Squad: {squad}")
    print(f"  Missions: {missions}")
    print(f"  Avg Performance: {avg_perf:.2f}/10")
    
    # Provide ordered ranks and allow quick auto-promotion
    rank_order = [
        'Cadet', 'Private', 'Corporal', 'Sergeant',
        'Lieutenant', 'Captain', 'Major', 'Colonel'
    ]

    print(f"\n{color.CYAN}Standard Rank Progression:{color.RESET} {', '.join(rank_order)}")
    print(f"{color.CYAN}Special Ranks:{color.RESET} Commander, Squad Leader, Strategist, Warrior, etc.")
    print("Enter a target rank, or type 'next' to promote within standard progression.")
    new_rank = input("Enter New Rank or 'next': ").strip()
    if not new_rank:
        print(color.RED + "No rank entered. Aborting." + color.RESET)
        return

    if new_rank.lower() == 'next':
        if current_rank in rank_order:
            idx = rank_order.index(current_rank)
            if idx >= len(rank_order) - 1:
                print(color.YELLOW + f"Soldier {name} is already at top rank ({current_rank})." + color.RESET)
                return
            new_rank = rank_order[idx + 1]
        else:
            print(color.RED + f"Current rank '{current_rank}' is a special rank. Auto-promotion only works for standard ranks." + color.RESET)
            print(f"Please enter the new rank manually.")
            return

    if new_rank == current_rank:
        print(color.YELLOW + f"Soldier is already ranked {current_rank}." + color.RESET)
        return
    
    if not confirm(f"Promote {name} from {current_rank} to {new_rank}"):
        print(color.RED + "Operation cancelled." + color.RESET)
        return

    update_query = """
        UPDATE SOLDIER
        SET Rank = %s
        WHERE SoldierID = %s;
    """

    try:
        with connection.cursor() as cursor:
            cursor.execute(update_query, (new_rank, soldier_id))
        connection.commit()
        print(color.GREEN + f"✔ {name} successfully promoted from {current_rank} to {new_rank}!" + color.RESET)
    except Exception as e:
        connection.rollback()
        print(color.RED + f"✖ ERROR: {e}" + color.RESET)
