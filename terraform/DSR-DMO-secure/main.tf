resource "aws_s3_bucket" "dmo_data" {
  bucket = "dmo-migration-data-secure"
  tags = { Name = "dmo-data", Owner = "AMP", Env = "prod" }
}

resource "aws_s3_bucket_public_access_block" "dmo_block" {
  bucket = aws_s3_bucket.dmo_data.id
  block_public_acls = true
  block_public_policy = true
  ignore_public_acls = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "dmo_enc" {
  bucket = aws_s3_bucket.dmo_data.id
  rule {
apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
      kms_master_key_id = "arn:aws:kms:us-east-1:123456789012:key/xxx"
    }
    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket_versioning" "dmo_ver" {
  bucket = aws_s3_bucket.dmo_data.id
  versioning_configuration { status = "Enabled" }
}

data "aws_secretsmanager_secret_version" "db_pass" {
  secret_id = "dmo/db/password"
}

resource "aws_db_instance" "dmo_db" {
  identifier = "dmo-db-secure"
  engine = "postgres"
  instance_class = "db.t3.micro"
  username = "admin"
  password = data.aws_secretsmanager_secret_version.db_pass.secret_string
  storage_encrypted = true
  kms_key_id = "arn:aws:kms:us-east-1:123456789012:key/xxx"
}
