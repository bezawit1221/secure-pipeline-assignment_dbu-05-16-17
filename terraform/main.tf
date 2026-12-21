resource "aws_s3_bucket" "assignment_test" {
  bucket = "secure-pipeline-assignment-test-bucket"

  tags = {
    Name = "Security Scan Test"
  }
}

resource "aws_s3_bucket_public_access_block" "assignment_test" {
  bucket = aws_s3_bucket.assignment_test.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}