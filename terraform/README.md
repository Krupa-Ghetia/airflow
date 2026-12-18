# QuevarX — AWS Infrastructure (Terraform)

Infrastructure-as-code for the QuevarX Airflow platform on AWS (Phase 2).
Region: `ap-south-1` (Mumbai) · Project: `quevarx` · Environment: `prod`.

## Layout

```
terraform/
├── bootstrap/          # One-off: S3 state bucket + DynamoDB lock table.
│                       # Has its OWN local state (chicken-and-egg: it creates
│                       # the bucket the root's remote state lives in).
├── modules/
│   └── network/        # VPC, subnets, route tables, IGW, security groups,
│                       # VPC endpoints. Self-contained; outputs.tf is its API.
├── main.tf             # Root composition — instantiates the modules.
├── versions.tf         # Required versions + S3 remote backend.
├── providers.tf        # AWS provider + default_tags.
├── variables.tf        # Root input variables.
├── terraform.tfvars    # Committed values (safe to publish; alb_ingress open).
├── outputs.tf          # Re-exported module outputs.
└── local.auto.tfvars   # GITIGNORED — per-machine apply-time overrides (home IP).
```

## State

- **Root** uses a remote **S3 backend** (`versions.tf`) with a **DynamoDB lock**.
- **bootstrap/** uses **local state** and must be applied first (it creates the
  bucket + table the root backend references).

## Prerequisites

- Terraform `>= 1.9.0` (AWS provider `~> 6.0`).
- An AWS account — **created only at first `apply`** (account creation starts the
  6-month Free-plan clock). All code is written/reviewed first with no account.

## First-time setup

1. **Bootstrap the state backend** (once):
   ```zsh
   cd bootstrap
   # set a globally-unique state_bucket_name in terraform.tfvars first
   terraform init && terraform apply
   ```
2. **Create `local.auto.tfvars`** in this dir (gitignored — not in a fresh clone):
   ```hcl
   alb_ingress_cidr = "<your-public-ip>/32"   # curl -s https://checkip.amazonaws.com
   ```
3. **Apply the root:**
   ```zsh
   cd terraform
   terraform init      # configures the S3 backend
   terraform apply
   ```

## Conventions

- `terraform fmt -recursive terraform` before every commit (the only pre-account check).
- Security groups use separate `aws_vpc_security_group_{ingress,egress}_rule`
  resources (never inline) — each SG starts fully closed, least-privilege.
- No NAT gateway: private egress to AWS services is via VPC endpoints.
- No SSH: admin access is via SSM Session Manager.
- Tear down between sessions (`terraform destroy`) to stay within Free-plan credits.

## Status

First cut = `backend` + `network` (functionally complete). Next modules:
`data` (RDS) → `secrets` → `compute` → `ingress` → `registry` → CI/CD pipeline.