
##OUTPUT SECRET MANAGER VERSION
####https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/secretsmanager_secret_version


output "id" {
  description = "ID of the secret"
  value = aws_secretsmanager_secret_version.secret_version.id
}
output "arn" {
  description = "ARN of the secret"
  value = aws_secretsmanager_secret_version.secret_version.arn
}

output "version_id" {
  description = "Version ID of the secret"
  value = aws_secretsmanager_secret_version.secret_version.version_id
}

