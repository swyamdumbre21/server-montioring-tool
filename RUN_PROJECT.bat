@echo off
echo ========================================
echo   VPS Monitoring Project Launcher
echo ========================================
echo.

echo [1/5] Navigating to project folder...
cd /d "%~dp0"
echo Current directory: %CD%
echo.

echo [2/5] Starting monitoring stack...
docker-compose up -d
echo.

echo [3/5] Checking service status...
docker-compose ps
echo.

echo [4/5] Waiting for services to initialize (10 seconds)...
timeout /t 10 /nobreak > nul
echo.

echo [5/5] Opening Grafana dashboard...
start http://localhost:3000
echo.
echo ========================================
echo   Services Started Successfully!
echo ========================================
echo.
echo Access URLs:
echo - Grafana Dashboard: http://localhost:3000
echo - Prometheus: http://localhost:9090
echo - Blackbox Exporter: http://localhost:9115
echo.
echo To stop services, run: docker-compose down
echo.
pause