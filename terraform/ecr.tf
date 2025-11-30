// ECR repository for Strapi image
resource "aws_ecr_repository" "strapi" {
  name = "${local.project}-${var.env}-strapi"
}
