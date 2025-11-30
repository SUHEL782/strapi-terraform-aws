// Example security group for ECS tasks
resource "aws_security_group" "ecs_tasks" {
  name        = "${local.project}-${var.env}-ecs-tasks"
  description = "Allow inbound traffic to Strapi from ALB"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 1337
    to_port     = 1337
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
