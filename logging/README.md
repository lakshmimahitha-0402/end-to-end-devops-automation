# Centralized Logging with Loki and Grafana Alloy

## Overview

Implemented centralized logging for the Flask application deployed on Kubernetes using Grafana Loki and Grafana Alloy.

Alloy collects container logs from the Kubernetes node and forwards them to Loki. Grafana queries Loki to display and explore application logs.

## Architecture

```text
Flask Application (Kubernetes)
          |
          v
Container Logs (/var/log/containers)
          |
          v
Grafana Alloy
          |
          v
Grafana Loki
          |
          v
Grafana Explore
```

## Components

### Grafana Loki
- Deployed in the `logging` namespace.
- Uses SingleBinary deployment mode.
- Uses filesystem-based storage.
- Persistent volume configured with 2Gi capacity.
- Exposes HTTP service on port 3100.

### Grafana Alloy
- Deployed in the `logging` namespace.
- Runs as a single Deployment replica.
- Collects Flask container logs from `/var/log/containers/`.
- Filters logs belonging to the `default` namespace and `flask-app` container.
- Forwards logs to Loki through its Kubernetes service.

### Grafana
- Configured with Loki as a data source.
- Used Grafana Explore to query and inspect application logs.

## Configuration Files

| File | Purpose |
|---|---|
| `loki-values.yaml` | Loki Helm configuration |
| `alloy-values.yaml` | Alloy Helm configuration |
| `loki-rendered.yaml` | Rendered Loki Kubernetes manifests |
| `alloy-rendered.yaml` | Rendered Alloy Kubernetes manifests |

## Useful Commands

Check logging namespace:

```bash
kubectl get pods -n logging
```

Check Loki logs:

```bash
kubectl logs -n logging loki-0
```

Check Alloy logs:

```bash
kubectl logs -n logging deployment/alloy -c alloy
```

Port-forward Loki:

```bash
kubectl port-forward -n logging service/loki 3100:3100
```

Check Loki readiness:

```bash
curl http://127.0.0.1:3100/ready
```

## LogQL Queries

View Flask application logs:

```logql
{namespace="default", container="flask-app"}
```

View only HTTP health-check requests:

```logql
{namespace="default", container="flask-app"} |= "/health"
```

View HTTP errors:

```logql
{namespace="default", container="flask-app"} |~ "\" [45][0-9][0-9] "
```

## Verification

Successfully verified:

- Loki pod running with persistent volume bound.
- Alloy successfully discovering and tailing Flask container log files.
- Logs successfully forwarded from Alloy to Loki.
- Flask `/health` requests visible in Grafana Explore.
- HTTP 200 responses and Prometheus `/metrics` requests visible in collected logs.

## Technologies

- Kubernetes
- Helm
- Grafana Alloy
- Grafana Loki
- Grafana
- LogQL
