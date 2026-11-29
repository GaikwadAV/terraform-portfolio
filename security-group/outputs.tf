
output "security_group_id" {
  description = "Security Group ID"
  value       = module.security_group.id
}

output "security_group_name" {
  description = "Security Group name"
  value       = module.security_group.name
}

output "security_group_vpc_id" {
  description = "VPC ID"
  value       = module.security_group.vpc_id
}

output "security_group_arn" {
  description = "Security Group ARN"
  value       = module.security_group.arn
}
