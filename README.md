## DSR Summary - All Rejected, All Fixed

| DSR | Component | Decision | Critical Findings | Top Risk |
| --- | --- | --- | --- | --- |
| DSR-001 | SMO - Migration Role | REJECTED | 3 | IAM Trust `AWS: "*"` + `Action: "*"` - Full Admin |
| DSR-002 | UNO - Network | REJECTED | 2 | Security Group `0.0.0.0/0` on SSH/RDP |
| DSR-003 | DMO - Data Migration | REJECTED | 2 | Public S3 Bucket + Hardcoded RDS Password |
| DSR-004 | ARA - App Replatforming | REJECTED | 1 | Secrets in Dockerfile + Container as Root |

---

## Key Fixes Delivered

**IAM & OIDC**
- `AWS: "*"` trust -> Specific SMO account only
- `Action: "*"` -> Least privilege actions only
- Permission Boundary added
- Long-lived AWS keys -> GitHub Actions OIDC short-lived tokens

**Network**
- `0.0.0.0/0` SSH/RDP -> Removed, SSM Session Manager + Bastion CIDR only
- VPC Flow Logs enabled to central logging
- IMDSv1 -> IMDSv2 required

**Data**
- Public S3 -> Private, Block Public Access, KMS encryption
- Hardcoded password -> Secrets Manager + rotation
- RDS public access -> Private subnet only

**CI/CD & Supply Chain**
- Unpinned actions -> Pinned to SHA
- No scanning -> Checkov, Semgrep, SAST/SCA, secrets scan
- No SBOM -> SBOM generation for ARA images
- No approval -> Prod approval gate required

**Golden AMI**
- No agents -> Astra + Sentinel agents required
- SSH open -> SSM Session Manager

---

## Scan Triage Summary

| Tool | Finding | Verdict |
| --- | --- | --- |
| Checkov | SG open to 0.0.0.0/0 | True Positive - CRITICAL |
| Checkov | S3 Public ACL | True Positive - CRITICAL |
| Semgrep | Hardcoded Password | True Positive - HIGH |
| Wiz | IMDSv1 on EC2 | True Positive - HIGH |
| CheckR | No VPC Flow Logs | True Positive - MEDIUM |
| Checkov | S3 Encryption Missing | False Positive - KMS enabled |

Details in `scans/triage.md`

---

## Compliance

- **SOX:** Change approvals logged, DSR evidence retained
- **PCI DSS:** S3 encryption, access logs, secrets rotation
- **AT&T + AWS Standards:** Least privilege, OIDC, encryption, logging

---

## How To Use This Repo

1. Start with `reports/weekly-report.md` - see the status I sent to Security Lead
2. Open any `DSR-*/dsr.md` - see the full review, findings, remediation
3. Compare `vulnerable/main.tf` vs `secure/main.tf` - see the exact fix
4. Open `scans/triage.md` - see how I triage real scan findings

---

## Skills Demonstrated

AWS Security | IAM | Terraform | OIDC | GitHub Actions | Checkov | Semgrep | Wiz | CheckR | STRIDE | DSR | SBOM | Secrets Manager | KMS | VPC | S3 | SSM | SOX | PCI DSS

---

**Author:** CAISY
**Role Simulated:** AMP Security Technical Lead
**Portfolio:** https://github.com/Dacaisy23/AMP-SECURITY-DSR
