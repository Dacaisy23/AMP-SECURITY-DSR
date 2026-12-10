resource "aws_s3_bucket" "dmo_data" {
  bucket = "dmo-migration-data"
}

resource "aws_s3_bucket_acl" "dmo_acl" {
  bucket = aws_s3_bucket.dmo_data.id
  acl = "public-read"
}

resource "aws_s3_bucket_policy" "dmo_public" {
  bucket = aws_s3_bucket.dmo_data.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
    Effect = "Allow"
    Principal = "*"
    Action = "s3:GetObject"
    Resource = "${aws_s3_bucket.dmo_data.arn}/*"
    }]
  })
}

resource "aws_db_instance" "dmo_db" {
  identifier = "dmo-db"
  engine = "postgres"
  instance_class = "db.t3.micro"
  username = "admin"
  password = "Password123!"
  storage_encrypted = false
}
