resource "aws_s3_bucket" "alb" {
  bucket = "alb-logs-bucket-sampaths"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}

resource "aws_s3_bucket" "waf_logs" {
  bucket = "waf-logs-bucket-sampaths"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}

