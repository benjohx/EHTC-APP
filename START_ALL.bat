@echo off
cls
echo.
echo ╔═══════════════════════════════════════════════╗
echo ║   E.H.C LOGISTICS PLATFORM - STARTUP WIZARD    ║
echo ╚═══════════════════════════════════════════════╝
echo.
echo This script will start both backend and frontend
echo.
echo Requirements:
echo   ✓ MySQL running
echo   ✓ Node.js 16+
echo   ✓ npm installed
echo.
pause

echo.
echo ========================================
echo  STEP 1: Checking MySQL
echo ========================================
echo.
mysql -u root -e "SELECT 'MySQL is running!' as status;" 2>nul
if %errorlevel% neq 0 (
    echo.
    echo ❌ MySQL is not running!
    echo Please start MySQL and try again.
    pause
    exit /b 1
)

echo.
echo ========================================
echo  STEP 2: Creating Database
echo ========================================
echo.
mysql -u root -e "CREATE DATABASE IF NOT EXISTS logistics_platform;" 2>nul
echo ✓ Database created (or already exists)

echo.
echo ========================================
echo  STEP 3: Opening Terminal Windows
echo ========================================
echo.
echo Starting Backend Server (Port 5000)...
echo.

cd /d "%~dp0"
start "E.H.C Backend Server" cmd /k "cd backend && npm start"

timeout /t 3 /nobreak

echo.
echo Starting Frontend Server (Port 3000)...
echo The frontend will open in your browser automatically
echo.

start "E.H.C Frontend App" cmd /k "cd frontend && npm start"

echo.
echo ╔═══════════════════════════════════════════════╗
echo ║         STARTUP IN PROGRESS                    ║
echo ╚═══════════════════════════════════════════════╝
echo.
echo Backend: http://localhost:5000
echo Frontend: http://localhost:3000
echo.
echo Please wait 30-60 seconds for both services to start...
echo.
pause
