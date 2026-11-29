#### https://github.com/terraform-aws-modules/terraform-aws-alb/blob/master/outputs.tf

output "tg_arn_suffix" {
  description = "ARN suffix for use with CloudWatch Metrics."
  value       = aws_lb_target_group.this[*].arn_suffix
}

output "tg_arn" {
  description = "ARN of the Target Group (matches id)."
  value       = aws_lb_target_group.this[*].arn
}

output "tg_id" {
  description = "ARN of the Target Group (matches arn)."
  value       = aws_lb_target_group.this[*].id
}

output "tg_name" {
  description = "Name of the Target Group."
  value       = aws_lb_target_group.this[*].name
}

output "tg_tags_all" {
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
  value       = aws_lb_target_group.this[*].tags_all
}


## HTTPS LISTNER RULES

output "https_rule_arn" {
  description = "The ARN of the rule (matches arn)"
  value       = aws_lb_listener_rule.https_listener_rule[*].arn
}

output "https_rule_id" {
  description = " The ARN of the rule (matches id)"
  value       = aws_lb_listener_rule.https_listener_rule[*].id
}

## HTTP TCP LISTNER RULES

output "http_tcp_rule_arn" {
  description = "The ARN of the rule (matches arn)"
  value       = aws_lb_listener_rule.http_tcp_listener_rule[*].arn
}

output "http_tcp_rule_id" {
  description = " The ARN of the rule (matches id)"
  value       = aws_lb_listener_rule.http_tcp_listener_rule[*].id
}