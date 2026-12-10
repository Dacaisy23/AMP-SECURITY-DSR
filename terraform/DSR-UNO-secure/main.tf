resource "aws_vpc" "uno_vpc" {
  cidr_block = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support = true
  tags = { Name = "uno-vpc", Owner = "AMP", Env = "prod" }
}

resource "aws_subnet" "uno_private" {
  vpc_id = aws_vpc.uno_vpc.id
  cidr_block = "10.0.2.0/24"
  map_public_ip_on_launch = false
  tags = { Name = "uno-private" }
}

resource "aws_security_group" "uno_sg" {
  name = "uno-secure-sg"
  vpc_id = aws_vpc.uno_vpc.id

# Only allow SSH from bastion / VPN, never 0.0.0.0/0
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
    description = "SSH only from internal bastion"
  }

  egress {
    from_port = 443
    to_port = 443
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTPS egress only"
  }
}

resource "aws_flow_log" "uno_flow_log" {
  vpc_id = aws_vpc.uno_vpc.id
  traffic_type = "ALL"
  log_destination_type = "cloud-watch-logs"
  log_destination = aws_cloudwatch_log_group.uno_flow.arn
  iam_role_arn = aws_iam_role.uno_flow_role.arn
}
