# Docker Setup Instructions

## Step 1: Install Docker Desktop
1. Go to https://www.docker.com/products/docker-desktop/
2. Download and install Docker Desktop for Windows
3. Start Docker Desktop after installation
4. Wait for Docker to fully start (whale icon in system tray should be running)

## Step 2: Verify Installation
Open PowerShell or Command Prompt and run:
```powershell
docker --version
docker-compose --version
```

## Step 3: Run the Monitoring Project
Navigate to your project folder and run:
```powershell
cd "c:\Users\Wxarton\Desktop\server monitoring"
docker-compose up -d
```

## Step 4: Check Services
Verify all services are running:
```powershell
docker-compose ps
```

## Step 5: Access Interfaces
- Grafana: http://localhost:3000 (admin/admin)
- Prometheus: http://localhost:9090
- Blackbox Exporter: http://localhost:9115

## Step 6: Configure Grafana
1. Add Prometheus as data source (URL: http://prometheus:9090)
2. Create a dashboard with panels for:
   - probe_success (shows if checks pass/fail)
   - probe_duration_seconds (response time)
   - probe_http_status_code (HTTP status)

## Troubleshooting
If Docker doesn't work:
- Restart Docker Desktop
- Restart your computer
- Check Windows Features for Hyper-V and Containers