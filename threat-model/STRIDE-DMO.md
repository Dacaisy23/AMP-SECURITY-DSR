# STRIDE - DMO Data Migration

## Data Flow
VMware DB -> DMO -> S3 Staging -> RDS in Workload Account

## Threats

### S - Spoofing
Threat: DMO job copies data to attacker bucket.
Mitigation: OIDC, IAM scoped to specific bucket ARN only.

### T - Tampering
Threat: Data changed during migration.
Mitigation: Checksums, hash verification, immutable S3 Object Lock.

### R - Repudiation
Threat: Admin deletes data, denies it.
Mitigation: CloudTrail data events, S3 access logs, MFA delete.

### I - Information Disclosure
Threat: Public bucket leaks PII / card data.
Mitigation: Block public access, KMS encryption, VPC endpoints, TLS only.

### D - Denial of Service
Threat: Migration job deletes bucket.
Mitigation: Versioning, Object Lock, backup, separate roles for read vs delete.

### E - Elevation of Privilege
Threat: DMO role with s3:* on * can read all buckets.
Mitigation: Least privilege - only dmo bucket ARN, only Get/PutObject.

## Top 3 Risks
1. Public S3 bucket - CRITICAL
2. Unencrypted data - CRITICAL
3. Hardcoded DB password - HIGH
