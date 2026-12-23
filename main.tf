terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "demo" {
  #checkov:skip=CKV_AWS_18:Demo bucket, access logging not needed
  #checkov:skip=CKV_AWS_144:Demo bucket, no cross-region replication
  #checkov:skip=CKV_AWS_145:Demo bucket, AES256 is enough here
  #checkov:skip=CKV2_AWS_61:Demo bucket, no lifecycle rules needed
  #checkov:skip=CKV2_AWS_62:Demo bucket, no event notifications needed
  bucket = "your-unique-demo-bucket-4121"
}

resource "aws_s3_bucket_public_access_block" "demo" {
  bucket                  = aws_s3_bucket.demo.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "demo" {
  bucket = aws_s3_bucket.demo.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
resource "aws_s3_bucket_versioning" "demo" {
  bucket = aws_s3_bucket.demo.id
  versioning_configuration {
    status = "Enabled"
  }
}


