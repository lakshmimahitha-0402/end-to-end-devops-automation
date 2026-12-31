# Prometheus and Grafana Monitoring

## Overview
This directory contains the monitoring configuration for the
End-to-End DevOps Automation project.

Prometheus collects application and container metrics, while
Grafana provides dashboards for visualization.

## Components
- Prometheus: Metrics collection and querying.
- Grafana: Monitoring dashboards.
- cAdvisor: Kubernetes container resource metrics.
- Kubernetes RBAC: Permissions for Prometheus metric discovery.

## Monitored Metrics

### Flask Application
- Total HTTP requests
- HTTP request rate
- HTTP response status codes
- Flask pod availability

### Container Resources
- Container CPU usage (millicores)
- Container memory usage (MiB)

## Kubernetes Resources
- prometheus-configmap.yaml
- prometheus-deployment.yaml
- prometheus-service.yaml
- prometheus-rbac.yaml
- grafana-deployment.yaml
- grafana-service.yaml

## Access

Prometheus:
http://localhost:9090

Grafana:
http://localhost:3000

These interfaces are accessed using kubectl port-forward.

## Dashboard Backup
The Grafana dashboard JSON export is included in this directory.

## Notes
This monitoring setup runs locally on Minikube for demonstration
and learning purposes. Grafana credentials are stored in a
Kubernetes Secret rather than hardcoded in the Deployment.
