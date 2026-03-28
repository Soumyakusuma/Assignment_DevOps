resource "aws_s3_bucket" "tummoc" {
  bucket = "tummoc_dev"

  tags = {
    Environment = "Dev"
  }
}
