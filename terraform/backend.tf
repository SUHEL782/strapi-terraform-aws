// backend.tf - S3 remote state example (optional)
terraform {
  backend "s3" {
    bucket = "<YOUR_BACKEND_BUCKET>"
    key    = "strapi-terraform-aws/terraform.tfstate"
    region = "us-east-1"
  }
}
