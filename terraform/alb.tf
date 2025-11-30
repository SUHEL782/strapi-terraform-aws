// ALB placeholder
resource "aws_lb" "alb" {
  name               = "${local.project}-${var.env}-alb"
  internal           = false
  load_balancer_type = "application"
  subnets            = [] // add subnet ids here
}
