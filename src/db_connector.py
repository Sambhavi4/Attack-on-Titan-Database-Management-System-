# ================================================================
#  db_connector.py
#  Secure MySQL Connection Module for Phase 4 Application
# ================================================================

import pymysql
import sys
from utils import color


def get_connection(host, user, password, database):
    """
    Establishes and returns a secure MySQL connection.
    Returns None if connection fails.
    """
    try:
        connection = pymysql.connect(
            host=host,
            user=user,
            password=password,
            database=database,
            cursorclass=pymysql.cursors.DictCursor,   # return rows as dictionaries
            autocommit=False                          # manual commit for updates
        )
        print(color.GREEN + "\n[✓] Database connection successful.\n" + color.RESET)
        return connection

    except pymysql.Error as e:
        print(color.RED + "[✗] Error connecting to the MySQL Database:" + color.RESET)
        print(color.YELLOW + str(e) + color.RESET, file=sys.stderr)
        return None
