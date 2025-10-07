locals {
  resource_name = "${var.cloud_provider}-${var.environment}-vpclink-${var.app_name}-${var.resource_suffix}-${var.correlative}"
  resource_name_nlb = "${var.cloud_provider}-${var.environment}-nlb-${var.app_name}-${var.resource_suffix}-${var.correlative}"
}
resource "aws_api_gateway_vpc_link" "example" {
  name        = local.resource_name
  description = "example description"
  target_arns = [aws_lb.example.arn]
  tags = merge(
    {
      Name = local.resource_name
    }
  )
}

resource "aws_lb" "example" {
  name               = local.resource_name_nlb
  internal           = true
  load_balancer_type = "network"
  security_groups    = [var.security_group_id]
  subnets            = [for subnet in var.subnet_private : subnet]
  enforce_security_group_inbound_rules_on_private_link_traffic = var.enforce_security_group_inbound_rules_on_private_link_traffic
  enable_deletion_protection = var.enable_deletion_protection_nlb
  enable_cross_zone_load_balancing = var.enable_cross_zone_load_balancing_nlb
  tags = merge(
    {
      Name = local.resource_name_nlb
    }
  )
}
resource "aws_lb_listener" "example" {
  load_balancer_arn = aws_lb.example.arn
  port              = "443"
  protocol          = "TCP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.target-group-443.arn
  }
}
resource "aws_lb_target_group" "target-group-443" {
  name_prefix     = "443-"
  port     = 443
  protocol = "TCP"
  target_type = "ip"
  vpc_id   = var.vpc_id
  lifecycle {
    create_before_destroy = true
  }
  health_check {
    protocol            = "TCP"
    port                = "443"
    interval            = 30
    timeout             = 10
    healthy_threshold   = 3
    unhealthy_threshold = 3
  }
}
resource "aws_lb_target_group_attachment" "target_attachment" {
  for_each          = toset(var.static_ips)
  target_group_arn  = aws_lb_target_group.target-group-443.arn
  target_id         = each.value
  availability_zone = "all"
  port              = 443
}