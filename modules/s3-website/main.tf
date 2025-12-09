variable "bucket_name" {
  type = string
}

variable "demo_message" {
  type = string
}

resource "aws_s3_bucket" "website" {
  bucket = var.bucket_name

  tags = {
    environment  = "dev"
    owner        = "acme"
    demo_message = var.demo_message
  }

  versioning {
    enabled = true
  }
}

resource "aws_s3_bucket_public_access_block" "website_block" {
  bucket = aws_s3_bucket.website.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
