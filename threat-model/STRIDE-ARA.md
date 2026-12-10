# STRIDE - ARA Application Replatforming

## Data Flow
Git -> CI -> Build AMI / Container -> Scan -> Deploy to Outposts

## Threats

### S - Spoofing
Threat: Attacker pushes fake image.
Mitigation: Sign images, ECR with IAM, only approved repos.

### T - Tampering
Threat: Attacker modifies Dockerfile to add backdoor.
Mitigation: Protected branches, image scanning, SBOM, hash check.

### R - Repudiation
Threat: Bad deploy with no trace.
Mitigation: CI logs, image tags with commit SHA, CloudTrail.

### I - Information Disclosure
Threat: Secrets in image layers leak.
Mitigation: No secrets in Dockerfile, Secrets Manager, scan for secrets.

### D - Denial of Service
Threat: App runs as root, crashes host.
Mitigation: Non-root, resource limits, read-only filesystem.

### E - Elevation of Privilege
Threat: Privileged container escapes to host.
Mitigation: Remove privileged, no root, IMDSv2, least privilege IAM.

## Top 3 Risks
1. Secrets in code - CRITICAL
2. Privileged root container - HIGH
3. No agents on AMI - HIGH
