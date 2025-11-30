// RDS placeholder (Postgres)
resource "aws_db_instance" "strapi_db" {
  allocated_storage    = 20
  engine               = "postgres"
  instance_class       = "db.t3.micro"
  name                 = "strapi"
  username             = "strapi"
  password             = random_password.db_password.result
  skip_final_snapshot  = true
  publicly_accessible  = false
}

resource "random_password" "db_password" {
  length           = 16
  override_char_set = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
}
