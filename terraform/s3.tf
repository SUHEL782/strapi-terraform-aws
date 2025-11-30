// S3 placeholders for artifacts/backups
resource "aws_s3_bucket" "artifacts" {
  bucket = "${local.project}-${var.env}-artifacts-${random_id.bucket_id.hex}"
  acl    = "private"
}

resource "random_id" "bucket_id" {
  byte_length = 4
}
