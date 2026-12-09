# Terraform

This directory starts with provider and version constraints only. No AWS resources are created by the initial scaffold.

Before adding/applying infrastructure:
1. Configure AWS credentials using a supported secure method (never commit keys).
2. Choose a region and set a budget alert.
3. Review EKS, NAT gateway, load balancer, public IPv4 and data-transfer costs.
4. Use `terraform plan` and inspect every change.
5. Keep state remote and encrypted before team use.
6. Destroy temporary resources after the demo and verify cleanup.

Never run `terraform apply -auto-approve` for this portfolio environment.
