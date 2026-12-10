# Weekly Security Report - AMP Security Technical Lead
Week: 10 Dec 2026
To: Security Lead
From: AMP Security Technical Lead

## Summary
4 DSRs completed this week. 4 REJECTED, 0 APPROVED.
No Critical findings shipped to prod.

## DSRs Completed
| DSR | Component | Decision | Critical | High |
| --- | --- | --- | --- | --- |
| DSR-001 | SMO Migration Role | REJECTED | 3 | 4 |
| DSR-002 | UNO Network | REJECTED | 2 | 2 |
| DSR-003 | DMO Data Migration | REJECTED | 2 | 2 |
| DSR-004 | ARA App Replatforming | REJECTED | 1 | 2 |

## Top Risks Still Open
1. SMO - Trust policy AWS: * - Owner: SMO Team - Due: 12 Dec
2. UNO - SG 0.0.0.0/0 on SSH/RDP - Owner: UNO Team - Due: 12 Dec
3. DMO - Public S3 bucket - Owner: DMO Team - Due: 13 Dec

## Threat Models
- STRIDE completed: SMO, UNO, DMO, ARA
- Top threat: Privilege escalation via cross-account IAM

## Pipeline Security
- GitHub Actions OIDC enabled for SMO, UNO
- SAST/SCA enabled: Checkov, Semgrep
- SBOM generated for ARA images
- Pending: CodeBuild + Astra Pipeline integration

## Compliance / Audit
- Evidence collected: DSR reports, scan reports, IAM reviews
- SOX: Change approvals logged
- PCI DSS: S3 encryption + access logs enabled for DMO

## Blockers
- Waiting on SMO team to fix trust policy before re-review
- Waiting on HCP workspace permissions review

## Next Week
- Re-review DSR-001, DSR-002 after fixes
- Assess new tooling: Wiz integration for HAF accounts
- Complete HCP workflow security review
