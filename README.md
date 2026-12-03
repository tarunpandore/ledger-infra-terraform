# ledger-infra-terraform

Modular Infrastructure-as-Code provisioning a multi-AZ, two-tier AWS environment (**17 resources**) for [backend-ledger](https://github.com/tarunpandore/backend-ledger) against **LocalStack** at **\$0 cloud spend**.

## Architecture

```text
Internet
   │  (TCP 80 / 443)
   ▼
[alb-sg] ──► Public Subnets (10.0.1.0/24, 10.0.2.0/24) + IGW
   │
   │  (TCP 3000 from alb-sg only)
   ▼
[app-sg] ──► Private Subnet (10.0.11.0/24) ──► EC2 App Host (t3.micro)
                                                  │  IAM Instance Profile
                                                  ▼  (s3:GetObject, s3:PutObject)
                                               S3 Artifacts Bucket (Public Access Blocked)
```

## Repository Layout

- `modules/network/` — VPC (`10.0.0.0/16`), Internet Gateway, 2 public + 2 private subnets across `ap-south-1a` / `ap-south-1b`, public route table associations, and `alb-sg`.
- `modules/compute/` — `app-sg` (referencing `alb-sg` on port `3000`), least-privilege IAM role + instance profile, private-subnet EC2 host with `user_data.sh`, and private S3 artifacts bucket (`Block Public Access` enabled).
- `environments/` — `dev.tfvars` (`10.0.0.0/16`, `t3.micro`) and `prod.tfvars` (`10.10.0.0/16`, `t3.small`).
- `.github/workflows/ci.yml` — Runs `terraform fmt -check -recursive`, `terraform validate`, `apply`, and `destroy` against a LocalStack service container on every push/PR.

## Measured Timings (LocalStack `2026.11.2`, Terraform `1.17.2`)

| Operation | Resources | Measured Duration |
| :--- | :--- | :--- |
| `terraform apply -var-file=environments/dev.tfvars -auto-approve` | **17 added** | **21.74s** |
| `terraform destroy -var-file=environments/dev.tfvars -auto-approve` | **17 destroyed** | **17.53s** |

## Drift Detection Example

1. Opened SSH (`TCP 22`, `0.0.0.0/0`) out-of-band on the app security group:
   ```bash
   awslocal ec2 authorize-security-group-ingress \
     --group-id sg-265963025dd460944 --protocol tcp --port 22 --cidr 0.0.0.0/0 --region ap-south-1
   ```
2. `terraform plan -var-file=environments/dev.tfvars` detected the unmanaged rule:
   ```text
   - from_port = 22
   Plan: 0 to add, 1 to change, 0 to destroy.
   ```
3. `terraform apply -var-file=environments/dev.tfvars -auto-approve` reverted the security group back to code (`0 added, 1 changed, 0 destroyed`).

## Quick Start (LocalStack)

```bash
# 1. Start LocalStack (lstk start / docker)
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -var-file=environments/dev.tfvars
terraform apply -var-file=environments/dev.tfvars -auto-approve

# 2. Tear down when done
terraform destroy -var-file=environments/dev.tfvars -auto-approve
```
