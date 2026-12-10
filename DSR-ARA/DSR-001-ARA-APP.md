# DSR-004 - ARA Application Replatforming Review
Component: ARA - Application Replatforming Automation
Account: Workload Accounts
Reviewer: AMP Security Technical Lead
Date: 10 Dec 2026
Decision: REJECTED - Do Not Deploy

## Summary
ARA builds golden AMIs and containers for migrated apps.
4 High/Critical findings found. Secrets in code and
containers running as root.

## Findings

### 1. [CRITICAL] Secrets hardcoded in Dockerfile / User Data
Risk: API keys and passwords in Git and in AMI history.
Fix: Remove from code. Use Secrets Manager / SSM Parameter Store.
Inject at runtime, never bake into image.

### 2. [HIGH] Container runs as root + privileged: true
Risk: If app is hacked, attacker gets root on host.
Fix: Run as non-root user, e.g. USER 1001. Remove privileged.
Add readOnlyRootFilesystem: true.

### 3. [HIGH] Golden AMI has no Astra / Sentinel agents
Risk: No monitoring, no vulnerability detection on Outpost VMs.
Fix: Install Astra and Sentinel agents in AMI build pipeline.
Verify agents report before AMI is approved.

### 4. [MEDIUM] No image scanning - No SBOM, no vulnerability scan
Risk: Old vulnerable libraries shipped to prod.
Fix: Scan image with Trivy / Wiz in CI. Generate SBOM.
Block deploy if Critical CVE exists.

## Decision
REJECTED. Fix findings 1 and 2 before re-review.
