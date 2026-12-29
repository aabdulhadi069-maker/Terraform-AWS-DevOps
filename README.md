# Terraform AWS Infrastructure — DevOps Assignment

**Student:** Abdul Hadi  
**Roll No:** SU92-BCSFM-S26-014  
**Repository:** https://github.com/aabdulhadi069-maker/Terraform-AWS-DevOps

This Terraform project defines:
- An Ubuntu EC2 instance
- A private MySQL 8.0 RDS database
- An S3 bucket with all public access blocked

## Prerequisites
- Terraform 1.5+
- AWS CLI configured with an IAM identity allowed to create EC2, RDS, VPC security groups, DB subnet groups, and S3 resources
- A default VPC with subnets in at least two Availability Zones for RDS

## Configure (PowerShell)
Set a strong database password and your public IPv4 address in CIDR /32 format. Never commit credentials.

```powershell
$env:TF_VAR_db_password = "REPLACE_WITH_A_STRONG_PASSWORD"
$env:TF_VAR_ssh_allowed_cidr = "YOUR_PUBLIC_IP/32"
aws configure
```

## Deploy
Run from this repository directory:

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

Review the plan carefully and type `yes` only if you approve the resources and AWS costs.

## Verify
```bash
terraform output
aws ec2 describe-instances --filters "Name=tag:Name,Values=abdulhadi-devops-ec2"
aws rds describe-db-instances --db-instance-identifier abdulhadi-devops-mysql
aws s3 ls
```

## Clean up
AWS resources may incur charges. When finished, review and run:

```bash
terraform destroy
```

Type `yes` only after reviewing the destroy plan.

**Important:** Publishing this configuration to GitHub does not deploy AWS resources. Actual deployment and screenshots of successful apply/results must be captured from an authorized AWS account.
