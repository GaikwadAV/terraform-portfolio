##https://registry.terraform.io/modules/terraform-aws-modules/alb/aws/6.4.0?tab=inputs
module "aws_lb" {
  source  = "terraform-aws-modules/alb/aws"
  version = "~> 8.3.1"

  name = var.name
  load_balancer_type = var.load_balancer_type
  internal      = var.internal

  vpc_id             = var.vpc_id
  subnets = var.subnets
  subnet_mapping            = var.subnet_mapping
  create_security_group = var.create_security_group
  security_groups    = var.security_groups
  target_groups = var.target_groups

  http_tcp_listeners = var.http_tcp_listeners
  http_tcp_listener_rules = var.http_tcp_listener_rules

  https_listeners = var.https_listeners
  https_listener_rules= var.https_listener_rules

  access_logs = var.access_logs
  enable_cross_zone_load_balancing = var.enable_cross_zone_load_balancing
  tags = var.tags
  lb_tags = var.lb_tags
  target_group_tags = var.target_group_tags

  http_tcp_listener_rules_tags = var.http_tcp_listener_rules_tags
  http_tcp_listeners_tags = var.http_tcp_listeners_tags
  https_listener_rules_tags = var.https_listener_rules_tags
  https_listeners_tags = var.https_listeners_tags

  # ATTRIBUTES
  drop_invalid_header_fields       = var.drop_invalid_header_fields
  preserve_host_header             = var.preserve_host_header
  enable_deletion_protection       = var.enable_deletion_protection
  idle_timeout = var.idle_timeout

}
