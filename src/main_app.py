#!/usr/bin/env python3
# ================================================================
#  main_app.py
#  Attack on Titan: Military Command System (Phase 4 CLI)
# ================================================================

import sys
import getpass
from utils import color, banner, divider, safe_int
from db_connector import get_connection
from queries import (
    squad_strength,
    titan_threat_for_mission,
    titan_behavior_timeline,
    territory_supply_readiness,
    wall_integrity_dashboard,
    soldier_service_profile,
    titan_danger_analyzer,
    mission_casualty_analysis,
    elite_soldier_rankings,
    territory_threat_assessment
)
from updates import (
    assign_soldier_to_mission,
    update_equipment_condition,
    cancel_supply_request,
    promote_soldier
)


def main_menu():
    """Display the main menu"""
    divider()
    print(color.BOLD + color.WHITE + "MAIN MENU" + color.RESET)
    divider()
    
    print(f"{color.CYAN}=== QUERY OPERATIONS ==={color.RESET}")
    print("  1. Squad Strength Report")
    print("  2. Titan Threat Intelligence (Mission-based)")
    print("  3. Titan Behavior Evolution Timeline")
    print("  4. Territory Supply Readiness Dashboard")
    print("  5. Wall Integrity + Territory Risk Dashboard")
    print("  6. Mission Casualty Analysis")
    print("  7. Elite Soldier Rankings")
    print("  8. Territory Threat Assessment")
    
    print(f"\n{color.YELLOW}=== UPDATE OPERATIONS ==={color.RESET}")
    print("  9. Assign Soldier to Mission [INSERT]")
    print("  10. Update Equipment Condition [UPDATE]")
    print("  11. Cancel Supply Request [DELETE]")
    # Record Casualty Report removed
    print("  13. Promote Soldier [UPDATE]")
    
    print(f"\n{color.PURPLE}=== EXTRA FEATURES ==={color.RESET}")
    print("  14. Soldier Service Profile")
    print("  15. Titan Danger Analyzer")
    
    print(f"\n{color.RED}  0. Exit System{color.RESET}")
    divider()


def main():
    banner()
    
    print(color.CYAN + "Welcome to the Military Command System.\n" + color.RESET)
    
    # Get database credentials
    print(color.WHITE + "Database Connection Setup:" + color.RESET)
    host = input("MySQL Host [localhost]: ").strip() or "localhost"
    user = input("MySQL User [root]: ").strip() or "root"
    password = getpass.getpass("MySQL Password: ")
    database = input("Database Name [aot_world]: ").strip() or "aot_world"
    
    # Establish connection
    print(color.YELLOW + "\nConnecting to database..." + color.RESET)
    connection = get_connection(host, user, password, database)
    
    if connection is None:
        print(color.RED + "✖ Failed to connect to database. Exiting." + color.RESET)
        sys.exit(1)
    
    print(color.GREEN + "✔ Database connection established.\n" + color.RESET)
    
    # Main loop
    while True:
        main_menu()
        choice = safe_int("Enter your choice: ", default=-1)
        
        try:
            if choice == 1:
                squad_strength(connection)
            elif choice == 2:
                titan_threat_for_mission(connection)
            elif choice == 3:
                titan_behavior_timeline(connection)
            elif choice == 4:
                territory_supply_readiness(connection)
            elif choice == 5:
                wall_integrity_dashboard(connection)
            elif choice == 6:
                mission_casualty_analysis(connection)
            elif choice == 7:
                elite_soldier_rankings(connection)
            elif choice == 8:
                territory_threat_assessment(connection)
            elif choice == 9:
                assign_soldier_to_mission(connection)
            elif choice == 10:
                update_equipment_condition(connection)
            elif choice == 11:
                cancel_supply_request(connection)
            elif choice == 12:
                print(color.YELLOW + "Record Casualty Report has been removed from this build." + color.RESET)
            elif choice == 13:
                promote_soldier(connection)
            elif choice == 14:
                soldier_service_profile(connection)
            elif choice == 15:
                titan_danger_analyzer(connection)
            elif choice == 0:
                print(color.RED + "\nClosing connection and exiting..." + color.RESET)
                connection.close()
                print(color.GREEN + "✔ System shutdown complete.\n" + color.RESET)
                sys.exit(0)
            else:
                print(color.RED + "Invalid choice. Please try again." + color.RESET)
        except Exception as e:
            print(color.RED + f"\n✖ ERROR: {e}\n" + color.RESET)
        
        input(color.WHITE + "\nPress Enter to continue..." + color.RESET)


if __name__ == "__main__":
    main()
