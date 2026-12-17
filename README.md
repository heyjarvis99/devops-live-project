# DevOps Live Project

![CI Pipeline](https://github.com/heyjarvis99/devops-live-project/actions/workflows/ci.yml/badge.svg)

End-to-end **DevOps & SRE** portfolio project demonstrating containerization, Infrastructure as Code (Terraform), automated CI/CD with GHCR, Prometheus/Grafana observability, and Kubernetes deployment.

## Architecture Overview

- **Application (`app/`):** Python **FastAPI** service with `/`, `/health`, and Prometheus `/metrics` endpoints, plus automated `pytest` unit tests (`app/tests/`).
- **Containerization (`app/Dockerfile`, `docker-compose.yml`):** Local multi-container stack running the FastAPI app, Prometheus, and auto-provisioned Grafana.
- **CI/CD (`.github/workflows/ci.yml`):** GitHub Actions pipeline running Python syntax checks (`py_compile`), `pytest`, `terraform validate`, and Docker image builds/pushes to **GitHub Container Registry (GHCR)**.
- **Infrastructure as Code (`terraform/`):** Validated 3-tier **AWS VPC** blueprint (Internet Gateway, public web subnet, private app/DB subnets, and security groups).
- **Observability (`monitoring/`):** Prometheus scraping config, proactive alerting rules (`alerts.yml`), and an auto-provisioned Grafana dashboard tracking request rate, CPU, and memory.
- **Orchestration (`k8s/`):** Production-style Kubernetes `Deployment` (2 replicas, resource limits, readiness/liveness probes) and `ClusterIP` `Service`.

## Quick Start (Local Docker Compose)

    docker compose up --build -d

- **FastAPI App:** http://localhost:8000 (Health: `/health`, Metrics: `/metrics`)
- **Prometheus:** http://localhost:9090
- **Grafana:** http://localhost:3000 (admin / admin)

To stop and clean up:

    docker compose down

## Quick Start (Local Kubernetes)

    docker build -t ghcr.io/heyjarvis99/devops-live-project:latest ./app
    kubectl apply -f k8s/
    kubectl port-forward svc/devops-live-app-svc 8080:80

Test in another terminal:

    curl http://localhost:8080/health

Clean up:

    kubectl delete -f k8s/
