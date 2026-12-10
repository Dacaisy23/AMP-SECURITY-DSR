# DSR-001 - SMO Migration Role Review
Component: SMO Orchestrator - Migration Role
Account: HAF
Reviewer: [CAISY] - AMP Security Technical Lead
Date: 10 Dec 2026
Decision: REJECTED - Do Not Deploy

## Summary
The module creates an IAM role for SMO to migrate apps.
7 Critical/High findings were found. The role would allow
any AWS account to assume it and gain full admin access.

## Findings

### 1. [CRITICAL] Trust Policy allows any AWS account - AWS: "*"
Risk: Any attacker with any AWS account can assume this role.
Fix: Limit Principal to specific HAF account and OIDC provider.
Use Condition on StringEquals for aws:PrincipalTag.

### 2. [CRITICAL] Permission Policy allows Action: "*" on Resource: "*"
Risk: Full admin. Compromised role = full account takeover.
Fix: Replace with least privilege. Only ec2:*, s3:GetObject
on specific buckets, scoped to migration resources.

### 3. [CRITICAL] No Permission Boundary
Risk: No maximum cap on permissions.
Fix: Attach permission boundary limiting to us-east-1
and specific services.

### 4. [HIGH] Long-lived Access Key created
Risk: Access keys leak in Git, logs, laptops.
Fix: Delete aws_iam_access_key. Use OIDC federation
for GitHub Actions with short-lived credentials.

### 5. [HIGH] Terraform version not pinned - ">= 4.0"
Risk: New provider version can break or change behavior.
Fix: Pin to exact version, e.g. version = "5.45.0".

### 6. [HIGH] S3 State Bucket - No Encryption, No Versioning, No Public Block
Risk: Terraform state contains secrets in plaintext.
Fix: Enable SSE-KMS, versioning, public access block,
MFA delete, and restrict bucket policy.

### 7. [HIGH] GitHub Actions - permissions: write-all + auto-approve
Risk: Compromised workflow can write to repo and deploy
to prod without approval.
Fix: permissions: id-token: write, contents: read.
Remove -auto-approve. Require environment approval.

## Decision
REJECTED. Fix findings 1-4 before re-review.
