# STRIDE - UNO Network Orchestrator

## Data Flow
UNO -> VPC -> Subnets -> Security Groups -> EC2 on Outposts

## Threats

### S - Spoofing
Threat: Attacker spoofs UNO to create rogue VPC.
Mitigation: OIDC, least privilege IAM, approvals.

### T - Tampering
Threat: Attacker changes SG to open 0.0.0.0/0.
Mitigation: Checkov in CI, drift detection, CloudTrail alerts on SG changes.

### R - Repudiation
Threat: Network change with no logs.
Mitigation: VPC Flow Logs + CloudTrail to central account.

### I - Information Disclosure
Threat: Data exfiltrated via open egress.
Mitigation: Egress limited to 443, VPC endpoints for S3, no 0.0.0.0/0 egress.

### D - Denial of Service
Threat: Public subnet flooded.
Mitigation: Private subnets, ALB + WAF, NACL rate limiting.

### E - Elevation of Privilege
Threat: Public EC2 with IMDSv1 used to steal role credentials.
Mitigation: IMDSv2 required, no public IP, SSM only.

## Top 3 Risks
1. 0.0.0.0/0 on SSH/RDP - CRITICAL
2. Public IP on workload VMs - CRITICAL
3. No Flow Logs - HIGH
