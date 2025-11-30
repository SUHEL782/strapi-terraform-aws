output "ecr_repository_url" {
  description = "ECR repository for Strapi"
  value       = aws_ecr_repository.strapi.repository_url
  sensitive   = false
}

output "rds_endpoint" {
  value = aws_db_instance.strapi_db.address
  description = "RDS connection endpoint"
}
