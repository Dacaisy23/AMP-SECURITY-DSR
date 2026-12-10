# DSR-003 - DMO Data Migration Review
Component: DMO - Data Migration Orchestrator
Account: HAF + Workload Accounts
Reviewer: AMP Security Technical Lead
Date: 10 Dec 2026
Decision: REJECTED - Do Not Deploy

## Summary
DMO copies databases and files from VMware to AWS.
5 Critical/High findings found. S3 bucket is public and
data is not encrypted.

## Findings

### 1. [CRITICAL] S3 Bucket is Public - ACL public-read + public policy
Risk: Migrated data, including PII / card data, exposed to internet.
Fix: Block all public access. Bucket policy denies public. Private only.

### 2. [CRITICAL] No Encryption - S3 + RDS not encrypted
Risk: If disk stolen or snapshot shared, data readable in plaintext.
Fix: S3 SSE-KMS with customer key. RDS storage encrypted with KMS.
Require TLS in transit.

### 3. [HIGH] Database password hardcoded in Terraform
Risk: Password in Git history forever, anyone with repo access has DB access.
Fix: Remove from code. Use Secrets Manager. Terraform reads secret via data source.
Rotate secret after migration.

### 4. [HIGH] No versioning, no MFA delete, no object lock
Risk: Ransomware or accidental delete wipes migration data.
Fix: Enable versioning + MFA delete + Object Lock for critical buckets.

### 5. [MEDIUM] No logging - No S3 access logs, no CloudTrail data events
Risk: Cannot prove who accessed data for SOX / PCI DSS audit.
Fix: Enable S3 access logs to central logging bucket. Enable CloudTrail
data events for S3 and RDS.

## Decision
REJECTED. Fix findings 1, 2, 3 before re-review.
