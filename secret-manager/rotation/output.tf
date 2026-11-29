# SECRET MANAGER ROTATION
#### https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/secretsmanager_secret_rotation.html


output "id" {
  description = "Amazon Resource Name (ARN) of the secret id."
  value = aws_secretsmanager_secret_rotation.rotation.id
}

output "arn" {
  description = "Amazon Resource Name (ARN) of the secret."
  value = aws_secretsmanager_secret_rotation.rotation.rotation_lambda_arn
}

output "rotation_enabled" {
  description = "Specifies whether automatic rotation is enabled for this secret."
  value = aws_secretsmanager_secret_rotation.rotation.rotation_enabled
}