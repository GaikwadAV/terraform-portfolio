# OUTPUT SECRET MANAGER
####https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/secretsmanager_secret.html



output "secret_id" {
  description = "ID of the created secret"
  value       = aws_secretsmanager_secret.secret.id
}

output "secret_arn" {
  description = "value"
  value       = aws_secretsmanager_secret.secret.arn
}

output "secret_replica" {
  description = "value"
  value       = aws_secretsmanager_secret.secret.replica

}

output "secret_tags" {
  description = "value"
  value       = aws_secretsmanager_secret.secret.tags_all
}