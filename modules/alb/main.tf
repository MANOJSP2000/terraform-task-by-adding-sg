resource "aws_lb" "this" {
  name               = "task-alb"
  load_balancer_type = "application"
  subnets            = var.subnets
  security_groups    = [var.security_group_id]

  lifecycle {
    prevent_destroy = false
  }
}
