# STRIDE Threat Model - SMO Orchestrator

Component: SMO - Service Migration Orchestrator
Account: HAF
Date: 10 Dec 2026

## Data Flow
GitHub Actions -> OIDC -> IAM Role -> SMO -> AWS Workload Accounts
SMO reads VM inventory, creates EC2, writes to S3 state.

## Threats

### S - Spoofing
Threat: Attacker fakes GitHub workflow to assume SMO role.
Mitigation: OIDC with strict sub claim: repo + branch + workflow.
No long-lived keys.

### T - Tampering
Threat: Attacker modifies Terraform code to add backdoor IAM.
Mitigation: Protected branches, required approvals, Checkov + Semgrep
in pipeline, signed commits.

### R - Repudiation
Threat: Attacker deploys and deletes logs to hide action.
Mitigation: CloudTrail to central logging account, immutable logs,
no delete permission for SMO role.

### I - Information Disclosure
Threat: Terraform state with secrets leaked via S3.
Mitigation: S3 SSE-KMS, versioning, public block, bucket policy
denies public, least privilege read.

### D - Denial of Service
Threat: Bad automation loop creates 1000s of EC2 instances.
Mitigation: Service quotas, permission boundary, CloudWatch alarms,
manual approval for prod.

### E - Elevation of Privilege
Threat: SMO role with Action "*" escalates to admin in all accounts.
Mitigation: Least privilege policy + permission boundary.
Trust policy limited to HAF only. No cross-account admin.

## Top 3 Risks
1. Open trust policy - CRITICAL - Fixed with OIDC
2. Wildcard IAM - CRITICAL - Fixed with least privilege
3. State leak - HIGH - Fixed with KMS + bucket policy