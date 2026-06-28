@echo off
title Catopia - Start

set "DIR=%~dp0"

echo.
echo   ===== Catopia One-Click Start =====
echo.

REM === MySQL ===
echo [1/3] MySQL ...
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqladmin" -u root -p888999 ping >nul 2>&1
if errorlevel 1 (
    net start MySQL80 >nul 2>&1
    if errorlevel 1 (
        echo   [WARN] MySQL failed to start - continue anyway
    ) else (
        echo   MySQL started OK
    )
) else (
    echo   MySQL OK
)

REM === Backend ===
echo [2/3] SpringBoot ...
cd /d "%DIR%springboot"
if not exist "target\springboot-0.0.1-SNAPSHOT.jar" (
    echo   Building JAR, please wait...
    call mvn package -DskipTests -q >nul 2>&1
)
start "Catopia-Backend" java -jar "%DIR%springboot\target\springboot-0.0.1-SNAPSHOT.jar" --server.port=9091
echo   Backend launched on :9091

REM === Frontend ===
echo [3/3] Vue Frontend ...
cd /d "%DIR%vue"
if not exist "node_modules" (
    echo   npm install, please wait...
    call npm install >nul 2>&1
)
set NODE_OPTIONS=--openssl-legacy-provider
start "Catopia-Frontend" npx vue-cli-service serve --port 8080
echo   Frontend launching on :8080

REM === Done ===
echo.
echo   === All services launching ===
echo   Frontend : http://localhost:8080
echo   Backend  : http://localhost:9091
echo   Login    : admin / admin
echo   Backend ~10s, frontend ~20s.
echo.

start http://localhost:8080
pause
