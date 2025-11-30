// Example secrets storage (placeholder)
resource "aws_secretsmanager_secret" "db_credentials" {
  name = "${local.project}-${var.env}-db-creds"
}

resource "aws_secretsmanager_secret_version" "db_creds_version" {
  secret_id     = aws_secretsmanager_secret.db_credentials.id
  secret_string = jsonencode({ username = "strapi", password = random_password.db_password.result })
}
