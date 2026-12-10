# DSR-002 - UNO Network Review
Component: UNO - Unified Network Orchestrator
Account: HAF + Workload Accounts
Reviewer: AMP Security Technical Lead
Date: 10 Dec 2026
Decision: REJECTED - Do Not Deploy

## Summary
UNO creates VPC, subnets, security groups, and routes for migrated apps.
4 Critical/High findings found. The network would expose SSH and RDP
to the whole internet.

## Findings

### 1. [CRITICAL] Security Group allows 0.0.0.0/0 on SSH 22 and RDP 3389
Risk: Anyone on internet can brute-force servers.
Fix: Remove 0.0.0.0/0. Allow only bastion / VPN CIDR, e.g. 10.0.0.0/16.
Use SSM Session Manager, no public SSH.

### 2. [CRITICAL] Public subnet with auto-assign public IP + 0.0.0.0/0 route
Risk: All workload VMs get public IP, directly reachable.
Fix: Workloads in private subnets. No auto-assign public IP.
Public subnet only for NAT / ALB. Use NAT Gateway for egress.

### 3. [HIGH] No VPC Flow Logs
Risk: No visibility. Cannot investigate attack or prove compliance.
Fix: Enable VPC Flow Logs to CloudWatch / S3, encrypted, in central account.

### 4. [HIGH] No Network ACL, no encryption check, no tagging
Risk: No defense in depth, no audit trail.
Fix: Add NACL deny by default, require TLS, tag with Owner, AppID, Env.

## Decision
REJECTED. Fix findings 1 and 2 before re-review.