# AMP Security - DSR Simulation

Security reviews for the Agentic Migration Platform (AMP) -
a simulated VMware to AWS Outposts migration.

I act as the Security Technical Lead. I review Terraform modules,
IAM roles, and CI/CD pipelines before deployment, and I approve,
approve with conditions, or reject.

## DSRs

| DSR | Component | Focus | Decision |
| --- | --- | --- | --- |
| DSR-001 | SMO Migration Role | IAM, OIDC, Permission Boundary | REJECTED |
| DSR-002 | UNO Network | Security Groups, VPC, Flow Logs | REJECTED |
| DSR-003 | DMO Data Migration | S3 Public, Encryption, Secrets | REJECTED |
| DSR-004 | ARA App Replatforming | Secrets in code, Root Container, AMI Agents | REJECTED |

Each DSR folder has:
- DSR report with findings, severity, exact fix
- vulnerable/main.tf - bad code
- secure/main.tf - fixed code
- STRIDE threat model

## My Standard

No Critical finding ships. No wildcard IAM. No secrets in code.
No deployment without logging, scanning, and approval.

## Tools Used

Terraform, AWS IAM, OIDC, GitHub Actions, Checkov, Semgrep,
S3, VPC, Secrets Manager, SSM Session Manager, Astra, Sentinel
