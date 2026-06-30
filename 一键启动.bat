@echo off
title Catopia - Start

set "DIR=%~dp0"
cd /d "%DIR%"

echo.
echo   ===== Catopia One-Click Start =====
echo.

REM === Environment Check ===
where java >nul 2>&1 || (echo   [ERROR] JDK not found. Please install JDK 1.8+ & pause & exit /b 1)
where mvn  >nul 2>&1 || (echo   [ERROR] Maven not found. Please install Maven 3.6+ & pause & exit /b 1)
where node >nul 2>&1 || (echo   [ERROR] Node.js not found. Please install Node.js 16+ & pause & exit /b 1)
echo   JDK + Maven + Node.js OK

REM === MySQL Credentials ===
echo   Input your local MySQL credentials (Enter for default):
set /p MYSQL_USER="   Username [root]: "
if "%MYSQL_USER%"=="" set MYSQL_USER=root
set /p MYSQL_PASS="   Password [888999]: "
if "%MYSQL_PASS%"=="" set MYSQL_PASS=888999

REM === Find MySQL ===
echo.
echo [1/3] MySQL Setup ...
set MYSQL_CMD=
for %%p in (mysql.exe) do set MYSQL_CMD=%%~$PATH:p
if "%MYSQL_CMD%"=="" (
    if exist "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" set MYSQL_CMD=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe
)
if "%MYSQL_CMD%"=="" (
    echo   [ERROR] MySQL not found. Please install MySQL 8.0 first.
    pause
    exit /b 1
)

REM === Start MySQL service ===
"%MYSQL_CMD%" -u %MYSQL_USER% -p%MYSQL_PASS% -e "SELECT 1" >nul 2>&1
if errorlevel 1 (
    echo   Starting MySQL service...
    net start MySQL80 >nul 2>&1
    if errorlevel 1 net start MySQL >nul 2>&1
    timeout /t 3 /nobreak >nul
    "%MYSQL_CMD%" -u %MYSQL_USER% -p%MYSQL_PASS% -e "SELECT 1" >nul 2>&1
    if errorlevel 1 (
        echo   [ERROR] Cannot connect to MySQL. Check username/password.
        pause
        exit /b 1
    )
)
echo   MySQL connected

REM === Create database and import SQL ===
"%MYSQL_CMD%" -u %MYSQL_USER% -p%MYSQL_PASS% -e "CREATE DATABASE IF NOT EXISTS stray_animal DEFAULT CHARACTER SET utf8mb4" 2>nul
echo   Database stray_animal ready

REM Check if tables exist
"%MYSQL_CMD%" -u %MYSQL_USER% -p%MYSQL_PASS% stray_animal -e "SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA='stray_animal'" 2>nul | findstr /r "[0-9]" > %TEMP%\catopia_tbl.txt
set /p TBL_COUNT=<%TEMP%\catopia_tbl.txt
if "%TBL_COUNT%"=="0" (
    echo   First run: importing stray_animal.sql ...
    "%MYSQL_CMD%" -u %MYSQL_USER% -p%MYSQL_PASS% stray_animal < "%DIR%stray_animal.sql" 2>nul
    echo   Importing new_tables.sql ...
    "%MYSQL_CMD%" -u %MYSQL_USER% -p%MYSQL_PASS% stray_animal < "%DIR%sql\new_tables.sql" 2>nul
    echo   Database initialized
) else (
    echo   Database already has %TBL_COUNT% tables, skip import
)

REM === Create files directory ===
if not exist "%DIR%springboot\files" mkdir "%DIR%springboot\files"

REM === Set env vars for SpringBoot ===
set MYSQL_USER=%MYSQL_USER%
set MYSQL_PASS=%MYSQL_PASS%

REM === Backend ===
echo.
echo [2/3] SpringBoot ...
cd /d "%DIR%springboot"
if not exist "target\springboot-0.0.1-SNAPSHOT.jar" (
    echo   First run: building JAR (1-2 min)...
    call mvn package -DskipTests -q >nul 2>&1
    if errorlevel 1 (
        echo   [ERROR] Build failed. Check JDK and Maven installation.
        pause
        exit /b 1
    )
)
start "Catopia-Backend" java -jar "%DIR%springboot\target\springboot-0.0.1-SNAPSHOT.jar" --server.port=9091
echo   Backend launched on :9091

REM === Frontend ===
echo.
echo [3/3] Vue Frontend ...
cd /d "%DIR%vue"
if not exist "node_modules" (
    echo   First run: npm install (1-2 min)...
    call npm install >nul 2>&1
)
set NODE_OPTIONS=--openssl-legacy-provider
start "Catopia-Frontend" npx vue-cli-service serve --port 8080
echo   Frontend launching on :8080

REM === Done ===
echo.
echo   ===== All services launching =====
echo   Frontend : http://localhost:8080
echo   Backend  : http://localhost:9091
echo   Login    : admin / admin
echo   Backend ~10s, frontend ~20s.
echo.

start http://localhost:8080
pause
