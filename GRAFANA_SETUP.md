# Grafana Setup Steps

## Step 1: Configure Prometheus Data Source
1. Login to Grafana: http://localhost:3000 (admin/admin)
2. Click Connections → "Data sources"
3. Click "Add data source"
4. Search for and select "Prometheus"
5. Configure:
   - Name: Prometheus
   - URL: http://prometheus:9090
6. Click "Save & test" (should show green "Data source is working")

## Step 2: Import Dashboard
1. Click "Dashboards"
2. Click "Import"
3. Click "Upload JSON file"
4. Select grafana-dashboard.json
5. From dropdown, select "Prometheus" as data source
6. Click "Import"

## Step 3: Verify Dashboard
1. Go to "Dashboards" → "VPS Monitoring Dashboard"
2. Should show 4 panels with data
3. If no data, wait 30 seconds and refresh

## Troubleshooting
- If "Data source is working" fails: URL should be http://prometheus:9090
- If import fails: Make sure JSON file is valid
- If no data shows: Check that Prometheus has metrics (visit http://localhost:9090)