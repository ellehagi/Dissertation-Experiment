provider "aws" {
  region = "eu-west-2"
}

resource "aws_s3_bucket" "unencrypted_bucket" {
  bucket = "healthcare-unencrypted-bucket-example"
}

resource "aws_s3_bucket_public_access_block" "unencrypted_bucket_block" {
  bucket = aws_s3_bucket.unencrypted_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}