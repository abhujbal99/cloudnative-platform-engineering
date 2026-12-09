# Project plan

## Milestone 1 — Foundation
- Create the public GitHub repository.
- Add project overview, architecture and contribution conventions.
- Build and test the sample API locally.
- Add CI to run tests and build the container.

## Milestone 2 — Local Kubernetes
- Create a Kind cluster.
- Deploy the API with Deployment, Service and probes.
- Add resource requests/limits and non-root security context.
- Verify rollout, service discovery and recovery after deleting a pod.

## Milestone 3 — Infrastructure as Code
- Design AWS VPC and EKS modules.
- Add remote state guidance and state locking.
- Add formatting, validation, lint and security scanning.
- Keep apply disabled until a reviewed plan and budget check.

## Milestone 4 — GitOps
- Package the service with Helm.
- Bootstrap Argo CD.
- Reconcile deployment state from Git.
- Demonstrate drift correction and rollback.

## Milestone 5 — Observability and SRE
- Install Prometheus, Grafana and Loki.
- Define service-level indicators and objectives.
- Add alert rules and operational dashboards.
- Write incident and recovery runbooks.

## Milestone 6 — Security
- Scan source and images with Trivy.
- Scan Terraform with Checkov.
- Add Kubernetes NetworkPolicies and RBAC.
- Document secrets handling and supply-chain controls.

## Milestone 7 — Optional EKS showcase
- Review AWS costs and region.
- Apply Terraform only for the demo window.
- Deploy, capture evidence and test recovery.
- Destroy billable resources and verify cleanup.
