# Architecture decisions

## ADR-001: Local-first development
**Decision:** Use Kind for the default Kubernetes environment and make AWS EKS optional.

**Reason:** The project must be reproducible without ongoing cloud spend. EKS is not free, and related networking resources can cost more than the cluster itself.

## ADR-002: GitOps as the deployment model
**Decision:** Use Argo CD to reconcile Kubernetes resources from Git.

**Reason:** Desired state is reviewable, auditable and recoverable.

## ADR-003: Separate infrastructure and application delivery
**Decision:** Terraform provisions infrastructure; Helm and Argo CD manage application/platform workloads.

**Reason:** Clear ownership boundaries reduce coupling and make changes easier to review.
