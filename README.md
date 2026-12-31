# End-to-End DevOps Automation and Monitoring

An end-to-end DevOps project demonstrating application containerization, infrastructure management, configuration automation, Kubernetes deployment, monitoring and centralized logging.

The project uses a Python Flask application to demonstrate practical DevOps workflows using Docker, AWS, Terraform, Ansible, Kubernetes, Prometheus, Grafana, Loki and Grafana Alloy.

## Project Objectives

- Containerize a Python Flask application using Docker.
- Deploy the application on AWS EC2 using Docker and Nginx.
- Manage AWS infrastructure configuration using Terraform.
- Automate application deployment using Ansible.
- Deploy and expose the application using Kubernetes.
- Monitor application performance and container resources.
- Centralize application logs using Loki and Grafana Alloy.
- Maintain deployment configurations and documentation in GitHub.

## Architecture

### Application Deployment

```text
                 Developer
                     |
                     v
               GitHub Repository
                     |
          +----------+-----------+
          |                      |
          v                      v
      AWS EC2               Kubernetes
          |                      |
        Nginx                Ingress
          |                      |
          v                      v
       Gunicorn              Kubernetes Service
          |                      |
          v                      v
       Flask App              Flask Pods
```

### Monitoring and Logging

```text
       Flask Application
               |
       +-------+--------+
       |                |
       v                v
   Prometheus        Container Logs
       |                |
       v                v
    Grafana            Alloy
                        |
                        v
                       Loki
                        |
                        v
                 Grafana Explore
```

## Technologies Used

| Category | Technologies |
|---|---|
| Programming | Python, Flask |
| Version Control | Git, GitHub |
| Operating System | Linux, Ubuntu |
| Containerization | Docker |
| Infrastructure as Code | Terraform, AWS |
| Configuration Automation | Ansible |
| Container Orchestration | Kubernetes, Minikube |
| Web Server | Nginx, Gunicorn |
| Monitoring | Prometheus, Grafana |
| Logging | Grafana Loki, Grafana Alloy |
| Package Management | Helm |

## Project Structure

```text
end-to-end-devops-automation/
│
├── app/
│   ├── app.py
│   └── requirements.txt
│
├── docker/
│   └── Dockerfile
│
├── ansible/
│   └── deploy.yml
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── ingress.yaml
│
├── monitoring/
│   ├── prometheus.yml
│   ├── prometheus-configmap.yaml
│   ├── prometheus-deployment.yaml
│   ├── prometheus-service.yaml
│   ├── prometheus-rbac.yaml
│   ├── grafana-deployment.yaml
│   ├── grafana-service.yaml
│   ├── README.md
│   └── Grafana dashboard backup (.json)
│
├── logging/
│   ├── loki-values.yaml
│   ├── alloy-values.yaml
│   ├── loki-rendered.yaml
│   ├── alloy-rendered.yaml
│   └── README.md
│
├── screenshots/
├── scripts/
├── kubernetes/
├── .gitignore
└── README.md
```

## Application

The project contains a Python Flask application with the following endpoints:

| Endpoint | Description |
|---|---|
| `/` | Application homepage |
| `/health` | Application health check |
| `/metrics` | Prometheus application metrics |

Gunicorn is used as the production WSGI server, with access logs written to standard output for container log collection.

## Implementation

### 1. AWS EC2 Deployment

- Deployed the Flask application on an Ubuntu EC2 instance.
- Built and ran the application using Docker.
- Configured Gunicorn as the application server.
- Configured Nginx as a reverse proxy.
- Restricted public access to the application port.

Architecture:

`Browser → Nginx → Gunicorn → Flask`

### 2. Infrastructure as Code with Terraform

- Configured AWS infrastructure using Terraform.
- Defined infrastructure settings using variables.
- Added Terraform outputs.
- Configured EC2-related storage parameters.
- Validated configuration using Terraform format, validate and plan commands.

### 3. Deployment Automation with Ansible

Created an Ansible playbook to:

- Build the Flask Docker image.
- Deploy the application container.
- Configure container restart behavior.
- Wait for application availability.
- Verify the application health endpoint.

### 4. Kubernetes Deployment

Deployed the Flask application on Kubernetes using Minikube.

Implemented:

- Kubernetes Deployment with two replicas.
- ClusterIP Service.
- Nginx Ingress.
- Readiness and liveness probes.
- CPU and memory requests and limits.
- Application health verification.

### 5. Monitoring with Prometheus and Grafana

Implemented application and infrastructure monitoring.

**Prometheus:**
- Scrapes Flask application metrics.
- Collects Kubernetes container metrics through cAdvisor.
- Monitors Prometheus targets.

**Grafana:**
- Configured Prometheus as a data source.
- Created an application monitoring dashboard.
- Visualized HTTP requests, request rates, response status codes, pod availability, CPU usage and memory usage.

### 6. Centralized Logging with Loki and Alloy

Implemented centralized logging for the Flask Kubernetes application.

**Grafana Alloy:**
- Discovers Flask container log files.
- Collects logs from the Kubernetes node.
- Forwards

## Project Screenshots

### Grafana Monitoring Dashboard

![Grafana Dashboard - HTTP Metrics](screenshots/grafana-dashboard-1.png)

![Grafana Dashboard - Availability and Status](screenshots/grafana-dashboard-2.png)

![Grafana Dashboard - Resource Usage](screenshots/grafana-dashboard-3.png)

### Centralized Logging with Loki and Alloy

![Grafana Logs](screenshots/grafana-logs.png)

### Kubernetes Resources

![Kubernetes Pods](screenshots/kubernetes-resources.png)
