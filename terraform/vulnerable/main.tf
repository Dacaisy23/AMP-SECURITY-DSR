terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
}

resource "aws_iam_role" "smo_migration_role" {
  name = "smo-migration-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = { AWS = "*" }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "smo_policy" {
  name = "smo-policy"
  role = aws_iam_role.smo_migration_role.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = ["*"]
      Resource = ["*"]
    }]
  })
}

resource "aws_s3_bucket" "smo_state" {
  bucket = "smo-terraform-state"
}

resource "aws_iam_access_key" "smo_key" {
  user = "smo-service-user"
}