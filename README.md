# CloudNative Platform Engineering

A production-minded Kubernetes platform engineering portfolio project, developed locally first and optionally deployed to AWS EKS.

## Goals

- Reproducible infrastructure with Terraform
- Local Kubernetes development with Kind
- Containerized sample service with health and readiness probes
- CI with GitHub Actions
- GitOps delivery with Argo CD and Helm
- Observability with Prometheus, Grafana and Loki
- Security checks, SLOs, runbooks and recovery exercises

## Architecture

```mermaid
flowchart TB
    Dev[Developer] --> Git[GitHub Repository]
    Git --> CI[GitHub Actions]
    CI --> Scan[Tests + Trivy + Terraform checks]
    CI --> Registry[Container Registry]
    Git --> CD[Argo CD]
    CD --> K8s[Kubernetes Platform]
    Registry --> K8s
    K8s --> App[Sample API]
    K8s --> Obs[Prometheus + Grafana + Loki]
    TF[Terraform] --> Cloud[AWS VPC + EKS]
    TF --> Local[Local Kind cluster configuration]
    App --> Obs
```

## Cost-conscious execution model

1. Run the service and tests locally.
2. Run Kubernetes locally using Kind.
3. Validate Terraform and security checks without creating cloud resources.
4. Deploy to AWS EKS only for a time-boxed demonstration.
5. Destroy temporary AWS resources after validation.

**Important:** EKS, NAT gateways, load balancers, public IPv4 addresses, data transfer and other AWS resources can incur charges. Local development is the default. Never apply Terraform to AWS without reviewing the plan and estimated costs.

## Repository layout

```text
.
├── .github/workflows/
├── architecture/
├── docs/
├── app/
├── kubernetes/
├── helm/
├── argocd/
├── terraform/
├── observability/
├── security/
├── sre/
├── scripts/
├── Makefile
└── README.md
```

## Quick start

Requirements: Docker, Python 3.11+, make. Kind and kubectl are needed for the local Kubernetes milestone.

```bash
make install
make test
make run
```

Then open http://localhost:8080

## Project status

| Milestone | Status |
|---|---|
| Repository foundation and sample service | In progress |
| Local Kubernetes with Kind | Planned |
| Terraform infrastructure modules | Planned |
| GitHub Actions CI | Planned |
| Argo CD and Helm GitOps | Planned |
| Observability | Planned |
| Security and policy controls | Planned |
| SRE exercises and documentation | Planned |
| Optional AWS EKS deployment | Planned |

## Engineering principles

- Secure defaults; no secrets committed to Git.
- Least-privilege IAM and Kubernetes RBAC.
- Immutable container tags for deployable releases.
- Health checks, resource requests and limits.
- Observable services and actionable alerts.
- Documented rollback and disaster-recovery procedures.
- Infrastructure changes reviewed through Terraform plans.

## Disclaimer

This is a portfolio lab, not a certified production platform. Production readiness requires environment-specific threat modeling, capacity planning, operational ownership, security review and testing.
