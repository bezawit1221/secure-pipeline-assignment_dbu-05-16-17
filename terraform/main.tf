resource "aws_s3_bucket" "assignment_test" {
  bucket = "secure-pipeline-assignment-test-bucket"

  tags = {
    Name = "Security Scan Test"
  }
}

resource "aws_s3_bucket_public_access_block" "assignment_test" {
  bucket = aws_s3_bucket.assignment_test.id

  block_public_acls       =  true
  block_public_policy     =  true
  ignore_public_acls      =  true
  restrict_public_buckets = true
}resource "aws_s3_bucket_versioning" "assignment_test" {
  bucket = aws_s3_bucket.assignment_test.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "assignment_test" {
  bucket = aws_s3_bucket.assignment_test.id

  rule {
    id     = "expire-old-objects"
    status = "Enabled"

    filter {}

    expiration {
      days = 365
    }
  }
}