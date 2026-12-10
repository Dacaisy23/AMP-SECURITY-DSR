data "aws_secretsmanager_secret_version" "app_secrets" {
  secret_id = "ara/app/secrets"
}

resource "aws_instance" "ara_app" {
  ami = "ami-secure-golden"
  instance_type = "t3.micro"

  # No secrets in user_data. Use SSM + Secrets Manager.
  # AMI has Astra + Sentinel agents pre-installed and verified.

  metadata_options {
    http_endpoint = "enabled"
    http_tokens = "required" # IMDSv2 only
    http_put_response_hop_limit = 1
  }

  tags = {
    Name = "ara-app-secure"
    Owner = "AMP"
    Env = "prod"
  }
}
