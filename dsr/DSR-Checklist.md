# AMP DSR Checklist

## 1. Scope + Architecture
- [ ] Architecture diagram reviewed
- [ ] Data flow mapped
- [ ] STRIDE threat model completed
- [ ] Top 3 threats listed with mitigations

## 2. IAM - Highest Risk
- [ ] No `*` in actions or resources
- [ ] No long-lived access keys, use OIDC / roles only
- [ ] Trust policy limited to specific roles / accounts / OIDC subject
- [ ] Permission boundary attached
- [ ] Least privilege checked for each role
- [ ] Cross-account roles reviewed

## 3. Terraform / IaC
- [ ] Provider and module versions pinned, no `latest`
- [ ] No hardcoded secrets in code
- [ ] State file: S3 encrypted, versioned, DynamoDB lock, no public access
- [ ] HCP workflow: workspace permissions limited

## 4. CI/CD Pipeline
- [ ] GitHub Actions: OIDC federation, no stored AWS keys
- [ ] Workflow permissions least privilege, no `write-all`
- [ ] SAST / SCA / secrets scanning enabled
- [ ] SBOM generated
- [ ] Protected branches + approvals for prod

## 5. Secrets + Supply Chain
- [ ] Secrets in Secrets Manager / SSM, never in repo or logs
- [ ] Dependencies scanned, CVEs triaged
- [ ] Container / AMI from approved source

## 6. Logging + Monitoring
- [ ] CloudTrail enabled, logs to central account
- [ ] Application logs to approved pipeline
- [ ] Alerts for IAM changes, failed logins, privilege escalation

## 7. Outpost VM / AMI
- [ ] Golden AMI has Astra agent installed
- [ ] Golden AMI has Sentinel agent installed
- [ ] AMI hardened, no default users / open SSH

## 8. Scans + Findings
- [ ] Checkov / Semgrep / SAST / SCA reviewed
- [ ] Astra / Wiz / CheckR triaged
- [ ] Each finding: False Positive / Fixed / Accepted Risk
- [ ] Severity: Critical / High / Medium / Low
- [ ] Remediation steps written with owner

## 9. Compliance
- [ ] Meets AT&T and AWS security policy
- [ ] SOX / PCI DSS evidence captured if in scope

## 10. Decision
- [ ] APPROVED
- [ ] APPROVED WITH CONDITIONS
- [ ] REJECTED