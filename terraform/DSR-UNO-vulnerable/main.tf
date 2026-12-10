resource "aws_vpc" "uno_vpc" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "uno_public" {
  vpc_id = aws_vpc.uno_vpc.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true
}

resource "aws_security_group" "uno_sg" {
  name = "uno-open-sg"
  vpc_id = aws_vpc.uno_vpc.id

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH open to world"
  }

  ingress {
    from_port = 3389
    to_port = 3389
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "RDP open to world"
  }

  ingress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_route_table" "uno_public_rt" {
  vpc_id = aws_vpc.uno_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.uno_igw.id
  }
}
