terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.45.0"
    }
  }
  backend "s3" {
    bucket         = "smo-terraform-state-secure"
    key            = "smo/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    kms_key_id     = "arn:aws:kms:us-east-1:123456789012:key/xxx"
    dynamodb_table = "terraform-lock"
  }
}

resource "aws_iam_role" "smo_migration_role" {
  name = "smo-migration-role"
  permissions_boundary = "arn:aws:iam::123456789012:policy/smo-boundary"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Federated = "arn:aws:iam::123456789012:oidc-provider/token.actions.githubusercontent.com"
      }
      Action = "sts:AssumeRoleWithWebIdentity"
      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:sub" = "repo:my-org/amp-smo:ref:refs/heads/main"
        }
      }
    }]
  })
}

resource "aws_iam_role_policy" "smo_policy" {
  name = "smo-policy"
  role = aws_iam_role.smo_migration_role.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["ec2:Describe*", "ec2:CreateTags"]
      Resource = "*"
      Condition = {
        StringEquals = { "aws:RequestedRegion" = "us-east-1" }
      }
    }]
  })
}