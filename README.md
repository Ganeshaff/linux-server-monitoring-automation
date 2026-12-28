# Linux Server Monitoring & Automation

A hands-on infrastructure monitoring project implementing real-time Linux system observability, containerized monitoring services, threshold-based alerting and Bash-based health reporting.

## Project Overview

This project demonstrates the deployment and configuration of a local Linux monitoring environment using Prometheus, Grafana, Node Exporter and Docker Compose.

The monitoring stack provides visibility into system performance, resource utilization and monitoring endpoint availability.

## Architecture

```mermaid
flowchart TD
    A[Linux Server - Ubuntu WSL2] --> B[Node Exporter]
    B --> C[Prometheus]
    C --> D[Grafana Dashboard]
    D --> E[RAM Usage Alert]
    A --> F[Bash Health Check]
    F --> G[Health Report]
    H[Docker Compose] -. Manages .-> B
    H -. Manages .-> C
    H -. Manages .-> D
```

## Technologies Used

| Technology | Purpose |
|---|---|
| Ubuntu Linux | Infrastructure environment |
| WSL2 | Linux virtualization |
| Docker | Container deployment |
| Docker Compose | Multi-container management |
| Node Exporter | System metrics collection |
| Prometheus | Metrics collection and storage |
| Grafana | Visualization and alerting |
| PromQL | Metrics querying |
| Bash | Health check scripting |
| YAML | Service configuration |
| JSON | Dashboard configuration |

## Key Features

- Real-time Linux infrastructure monitoring
- CPU, memory, disk and network visualization
- Historical performance metrics
- Containerized monitoring infrastructure
- Threshold-based RAM alerting
- Bash-based system health reporting
- Persistent monitoring data
- Localhost-restricted monitoring endpoints
- Reusable dashboard configuration

## Monitoring Services

| Service | Port | Purpose |
|---|---|---|
| Grafana | 3000 | Visualization and alerting |
| Prometheus | 9090 | Metrics collection and storage |
| Node Exporter | 9100 | Linux system metrics collection |

All services are deployed locally using Docker Compose.
## Deployment

Prerequisites:

- Linux or compatible Ubuntu WSL2 environment
- Docker Engine
- Docker Compose
- Bash and curl

Validate the Docker Compose configuration:

```bash
docker compose config --quiet
```

Deploy the monitoring stack:

```bash
sudo docker compose up -d
```

Verify running containers:

```bash
sudo docker compose ps
```

Import the dashboard JSON from the grafana directory.

The dashboard is adapted from the community Node Exporter Full dashboard (ID 1860).

## Grafana Monitoring Dashboard

Visualizes Linux infrastructure metrics including CPU utilization, memory, disk usage, network activity and system uptime.

![Grafana Dashboard](assets/01-grafana-dashboard.png)

## Prometheus Metrics Collection

Prometheus collects metrics from Node Exporter and monitors its own availability.

Both scrape targets were verified successfully.

![Prometheus Targets](assets/02-prometheus-targets.png)

## RAM Alert Configuration

| Parameter | Configuration |
|---|---|
| Alert Name | High RAM Usage |
| Threshold | Above 80% |
| Evaluation Interval | 1 minute |
| Pending Period | 5 minutes |
| Data Source | Prometheus |

The alert lifecycle was tested by temporarily lowering the threshold to 5% and observing the Normal, Pending and Firing states.

The original 80% threshold was restored after testing.

![Grafana Alert](assets/03-grafana-ram-alert.png)

## Bash Health Monitoring

A Bash script collects system health information including:

- System uptime
- CPU load
- Memory and swap usage
- Disk utilization
- Docker and Cron service status
- Monitoring metrics endpoint availability

Execute the health check:

```bash
bash scripts/health-check.sh
```

Generate a local health report:

```bash
mkdir -p reports
bash scripts/health-check.sh > reports/latest-health-report.txt
```

![Bash Health Report](assets/04-bash-health-report.png)

## Container Management

The monitoring stack consists of three Docker containers:

- monitoring-grafana
- monitoring-prometheus
- monitoring-node-exporter

![Docker Containers](assets/05-docker-monitoring-containers.png)

## Repository Structure

```text
linux-server-monitoring-automation/
├── assets/
├── grafana/
│   └── linux-monitoring-dashboard.json
├── prometheus/
│   └── prometheus.yml
├── scripts/
│   └── health-check.sh
├── compose.yaml
├── .gitignore
└── README.md
```

## Security Practices

- Localhost-restricted service endpoints
- Non-root container users
- Dropped Linux container capabilities
- No-new-privileges security settings
- Read-only configuration mounts
- Digest-pinned container images
- Exclusion of generated reports and environment files

Node Exporter uses host networking, host PID access and a read-only host filesystem mount for system metrics collection. These settings reduce container isolation and require appropriate security review before production use.

## Testing and Validation

- Docker Compose configuration validation
- Prometheus configuration validation
- Metrics endpoint verification
- Grafana data source connectivity
- Dashboard visualization
- RAM alert lifecycle testing
- Bash syntax validation
- Health report generation
- Monitoring service restart verification

## Limitations

- Implemented in a local Ubuntu WSL2 lab
- Monitoring depends on WSL2 and Docker availability
- CPU utilization query adapted for WSL2 accounting behavior
- External alert notifications are not configured
- Grafana alert rule requires manual configuration
- Scheduled Cron execution is planned but not configured
- Not intended as a production-ready deployment

## Future Enhancements

- Scheduled health reports using Cron
- CPU and disk utilization alerts
- Email and messaging notifications
- Docker container metrics using cAdvisor
- Cloud-based monitoring deployment
- Infrastructure as Code integration

## Skills Demonstrated

Linux Administration | Docker | Docker Compose |
Infrastructure Monitoring | Observability |
Prometheus | Grafana | PromQL |
Bash Scripting | Troubleshooting | Alert Management

## Author

Ganesh Kumar S

Cloud Engineering  Project
