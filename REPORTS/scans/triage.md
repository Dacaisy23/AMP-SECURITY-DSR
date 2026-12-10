# Scan Triage - Checkov, Semgrep, Wiz, CheckR

## How I Triage
1. Is it real or false positive?
2. What is blast radius? Prod vs Dev, HAF vs Workload
3. Is there public exploit?
4. Severity = Exploitability x Impact x Exposure

## Triaged Findings

### 1. Checkov - CKV_AWS_23 - [CRITICAL - TRUE POSITIVE]
Tool: Checkov
Where: DSR-002 UNO - Security Group
Finding: Security group allows 0.0.0.0/0 on port 22
Verdict: Real. Fix: Remove 0.0.0.0/0, use SSM + bastion CIDR 10.0.0.0/16
Owner: UNO Team - Status: Open

### 2. Checkov - CKV_AWS_20 - [CRITICAL - TRUE POSITIVE]
Tool: Checkov
Where: DSR-003 DMO - S3 Bucket
Finding: S3 bucket ACL public-read
Verdict: Real. Fix: Block public access, private only
Owner: DMO Team - Status: Open

### 3. Semgrep - Hardcoded Password - [HIGH - TRUE POSITIVE]
Tool: Semgrep
Where: DSR-003 DMO - RDS password = "Password123!"
Verdict: Real. Fix: Use Secrets Manager, rotate secret
Owner: DMO Team - Status: Open

### 4. Wiz - Public EC2 with IMDSv1 - [HIGH - TRUE POSITIVE]
Tool: Wiz
Where: ARA Workload Accounts
Finding: EC2 allows IMDSv1, can steal role credentials
Verdict: Real. Fix: Require IMDSv2, http_tokens = required
Owner: ARA Team - Status: Fixed, verified

### 5. CheckR - No VPC Flow Logs - [MEDIUM - TRUE POSITIVE]
Tool: CheckR
Where: UNO VPC
Finding: VPC Flow Logs not enabled
Verdict: Real. Fix: Enable Flow Logs to central logging
Owner: UNO Team - Status: Open

### 6. Checkov - CKV_AWS_145 - [LOW - FALSE POSITIVE]
Tool: Checkov
Where: SMO State Bucket
Finding: S3 encryption not enabled - Scanner missed KMS config
Verdict: False Positive. KMS encryption is enabled in secure/main.tf
Status: Closed, documented

## Summary
Total: 6 findings
True Positive: 5
False Positive: 1
Fixed: 1
Open: 4
