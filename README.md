# VPS Monitoring Project

This project demonstrates basic external monitoring for a VPS hosting a game panel website using open-source tools.

## Project Overview

This monitoring setup provides external visibility into server availability and website responsiveness. It performs network connectivity checks and HTTP availability tests without requiring internal server access.

**Key Features:**
- Network reachability monitoring via ping
- Website availability and response time tracking
- Real-time dashboards for visualization
- Containerized deployment for easy setup

**Objectives:**
- Learn fundamental monitoring concepts
- Implement external monitoring without server agents
- Visualize monitoring data effectively

## Tools Used

The project utilizes three core open-source monitoring tools:

<p align="center">
  <img src="https://prometheus.io/assets/prometheus_logo.png" alt="Prometheus" width="150"/>
  <img src="https://grafana.com/static/img/logos/grafana_logo.png" alt="Grafana" width="150"/>
  <img src="https://prometheus.io/assets/blackbox_exporter_logo.png" alt="Blackbox Exporter" width="150"/>
  <img src="https://www.docker.com/wp-content/uploads/2022/03/Moby-logo.png" alt="Docker" width="150"/>
</p>

- **Prometheus**: Time-series database for metrics collection and storage
- **Blackbox Exporter**: Performs external network and HTTP probes
- **Grafana**: Provides visualization and dashboard capabilities
- **Docker**: Containerization platform for easy deployment

All components run in Docker containers for portability and ease of deployment.

## Architecture

The architecture follows a simple external monitoring pattern:

```
Monitoring Host
├── Blackbox Exporter (performs external probes)
├── Prometheus (collects and stores metrics)
└── Grafana (visualizes data)
    └── Target VPS
        ├── Server (IP address)
        └── Website (HTTP endpoint)
```

Blackbox Exporter handles external checks, Prometheus manages data collection, and Grafana presents the information through dashboards.

## Dashboard Preview

Here's a preview of the monitoring dashboard showing real-time metrics:

<p align="center">
  <img src="dash.png" alt="VPS Monitoring Dashboard" width="100%"/>
</p>

**Dashboard Features:**
- **VPS Ping Status**: Real-time connectivity check (UP/DOWN indicator)
- **Website HTTP Status**: HTTP response code monitoring (200 = OK)
- **Ping Response Time**: Network latency graph
- **Website Response Time**: HTTP request timing graph
- **Auto-refresh**: Updates every 30 seconds with fresh data

The dashboard provides immediate visibility into your server and website health!

## Setup Steps

1. **Prerequisites**: Install Docker and Docker Compose

2. **Configuration**: Prepare the configuration files:
   - `prometheus.yml` - Defines scrape jobs
   - `blackbox.yml` - Configures probe modules
   - `docker-compose.yml` - Defines services

3. **Deployment**:
   ```bash
   docker-compose up -d
   ```

4. **Access Interfaces**:
   - Grafana: http://localhost:3000 (admin/admin)
   - Prometheus: http://localhost:9090
   - Blackbox Exporter: http://localhost:9115

5. **Configuration**:
   - Add Prometheus as Grafana data source
   - Import the provided `grafana-dashboard.json` for instant visualization

## Quick Start for Screenshots

1. **Install Docker**: Follow `DOCKER_SETUP.md` instructions

2. **Run the stack**:
   ```bash
   cd "path/to/server monitoring"
   docker-compose up -d
   ```

3. **Configure Grafana**:
   - Login to http://localhost:3000 (admin/admin)
   - Add data source: Configuration → Data Sources → Add → Prometheus
   - URL: `http://prometheus:9090`
   - Save & Test

4. **Import Dashboard**:
   - Dashboards → Import
   - Upload `grafana-dashboard.json`
   - Select Prometheus data source

5. **Take Screenshots**:
   - Dashboard showing UP/DOWN status
   - Response time graphs
   - Prometheus metrics browser
   - Grafana data source configuration

## How Monitoring Works

The monitoring process operates through coordinated components:

1. **Blackbox Exporter** executes probes:
   - ICMP module: Network connectivity tests
   - HTTP module: Website availability checks

2. **Prometheus** scrapes metrics from Blackbox Exporter and stores time-series data

3. **Grafana** queries Prometheus and renders visualizations

Metrics collection occurs every 15 seconds, providing near real-time monitoring capabilities.

## Limitations

This implementation has several constraints:

- **External Monitoring Only**: No internal server metrics (CPU, memory, logs)
- **No Alerting**: Passive monitoring without notification systems
- **Local Deployment**: Runs on single host, not distributed
- **Basic Probes**: Limited to ping and HTTP checks
- **No Logging Integration**: Focuses on monitoring, not log aggregation

## Future Improvements

Potential enhancements include:

- Alert manager integration for notifications
- Additional probe types (SSL, DNS, TCP)
- Internal monitoring with node exporters
- Log aggregation with ELK stack
- Cloud-native deployment options
- Multi-target monitoring capabilities