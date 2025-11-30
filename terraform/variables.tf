variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "env" {
  description = "Deployment environment name (dev/staging/prod)"
  type        = string
  default     = "dev"
}
