resource "aws_instance" "ara_app" {
  ami = "ami-123456"
  instance_type = "t3.micro"

  user_data = <<-EOF
    #!/bin/bash
    export API_KEY="sk-live-123456789"
    export DB_PASSWORD="Password123!"
    docker run --privileged -u root my-app:latest
  EOF

  tags = { Name = "ara-app" }
}

resource "aws_ami" "ara_golden" {
  name = "ara-golden-no-agents"
  # No Astra, No Sentinel agents installed
}
