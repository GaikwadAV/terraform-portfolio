
output "instance_id" {
  description = "EC2 instance ID"
  value       = module.ec2_complete.id
}

output "instance_arn" {
  description = "EC2 instance ARN"
  value       = module.ec2_complete.arn
}

output "instance_public_ip" {
  description = "Public IP address"
  value       = module.ec2_complete.public_ip
}

output "instance_private_ip" {
  description = "Private IP address"
  value       = module.ec2_complete.private_ip
}

output "instance_public_dns" {
  description = "Public DNS name"
  value       = module.ec2_complete.public_dns
}

output "instance_private_dns" {
  description = "Private DNS name"
  value       = module.ec2_complete.private_dns
}
