# Security controls — implementation roadmap

- Trivy: scan source dependencies and built container images.
- Checkov: scan Terraform configuration.
- Kubernetes: non-root containers, dropped Linux capabilities, seccomp, read-only root filesystem.
- RBAC: least-privilege service accounts and roles.
- NetworkPolicy: default-deny baseline with explicit application flows.
- Secrets: use local environment variables only for local experiments; use a proper secret manager for cloud deployments. Never commit secrets.
- CI permissions: minimal GitHub Actions token permissions and pinned third-party actions before production use.
