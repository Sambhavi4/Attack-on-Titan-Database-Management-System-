#!/bin/bash
# ================================================================
#  setup_db.sh
#  Complete Setup Script for Attack on Titan Database Project
#  Phase 4 - Database Systems
# ================================================================

set -e  # Exit on error

echo "============================================================"
echo "  Attack on Titan Database Project - Setup Script"
echo "============================================================"
echo ""

# ================================================================
# STEP 1: Check Python Installation
# ================================================================
echo "[1/4] Checking Python installation..."
if ! command -v python3 &> /dev/null; then
    echo "❌ ERROR: Python 3 is not installed!"
    echo "Please install Python 3.8 or higher and try again."
    exit 1
fi

PYTHON_VERSION=$(python3 --version | cut -d ' ' -f 2)
echo "✓ Python $PYTHON_VERSION detected"
echo ""

# ================================================================
# STEP 2: Install Python Dependencies
# ================================================================
echo "[2/4] Installing Python dependencies..."
echo "Installing: pymysql"

# Check if pip is available
if ! command -v pip3 &> /dev/null; then
    echo "⚠ pip3 not found, trying pip..."
    if ! command -v pip &> /dev/null; then
        echo "❌ ERROR: pip is not installed!"
        echo "Please install pip and try again."
        exit 1
    fi
    PIP_CMD="pip"
else
    PIP_CMD="pip3"
fi

# Install PyMySQL (required for database connectivity)
$PIP_CMD install pymysql --quiet --disable-pip-version-check

# Optional: Install Flask if web dashboard is desired
read -p "Do you want to install Flask for web dashboard? (y/n, default: n): " INSTALL_FLASK
INSTALL_FLASK=${INSTALL_FLASK:-n}

if [[ "$INSTALL_FLASK" =~ ^[Yy]$ ]]; then
    echo "Installing Flask..."
    $PIP_CMD install flask --quiet --disable-pip-version-check
    echo "✓ Flask installed (web dashboard available)"
else
    echo "⊘ Skipping Flask (CLI only)"
fi

echo "✓ Python dependencies installed"
echo ""

# ================================================================
# STEP 3: Check MySQL Installation
# ================================================================
echo "[3/4] Checking MySQL installation..."
if ! command -v mysql &> /dev/null; then
    echo "❌ ERROR: MySQL is not installed!"
    echo "Please install MySQL 8.0+ and try again."
    exit 1
fi

MYSQL_VERSION=$(mysql --version)
echo "✓ $MYSQL_VERSION detected"
echo ""

# ================================================================
# STEP 4: Create and Populate Database
# ================================================================
echo "[4/4] Setting up database..."
echo "Please enter your MySQL root password when prompted."
echo ""
# Ask for MySQL username (default: root) so script works across different machines
read -p "MySQL User [root]: " MYSQL_USER
MYSQL_USER=${MYSQL_USER:-root}
echo "Please enter the password for MySQL user '$MYSQL_USER' when prompted."
echo ""

# Run MySQL commands
mysql --default-character-set=utf8mb4 -u "$MYSQL_USER" -p << 'MYSQL_SCRIPT'
-- Drop existing database if it exists
DROP DATABASE IF EXISTS aot_world;

-- Create new database
CREATE DATABASE aot_world;
USE aot_world;

-- Load schema
SOURCE src/schema.sql;

-- Populate with data
SOURCE src/populate.sql;

-- Verify setup
SELECT 'Database created successfully!' as Status;
SELECT 'DATA VERIFICATION' as Section;
SELECT COUNT(*) as TotalSoldiers FROM SOLDIER;
SELECT COUNT(*) as TotalSquads FROM SQUAD;
SELECT COUNT(*) as TotalTitans FROM TITAN;
SELECT COUNT(*) as TotalMissions FROM MISSION;
SELECT COUNT(*) as TotalEquipment FROM EQUIPMENT;
SELECT COUNT(*) as TotalWalls FROM WALL;
MYSQL_SCRIPT

# Check if MySQL command was successful
if [ $? -eq 0 ]; then
    echo ""
    echo "============================================================"
    echo "  SETUP COMPLETE!"
    echo "============================================================"
    echo ""
    echo "Installed Libraries:"
    echo "   - PyMySQL (database connectivity)"
    if [[ "$INSTALL_FLASK" =~ ^[Yy]$ ]]; then
        echo "   • Flask (web dashboard)"
    fi
    echo ""
    echo "Database Status:"
    echo "   - Name: aot_world"
    echo "   - Tables: 21 normalized tables"
    echo "   - Records: 350+ sample entries"
    echo ""
    echo "Next Steps:"
    echo "   1. Run CLI application:"
    echo "      cd src && python3 main_app.py"
    echo ""
    if [[ "$INSTALL_FLASK" =~ ^[Yy]$ ]]; then
        echo "   2. Run web dashboard (optional):"
        echo "      cd src/web && python3 server.py"
        echo "      Then open: http://localhost:5000"
        echo ""
    fi
    echo "============================================================"
else
    echo ""
    echo "❌ ERROR: Database setup failed!"
    echo "Please check your MySQL credentials and try again."
    exit 1
fi

