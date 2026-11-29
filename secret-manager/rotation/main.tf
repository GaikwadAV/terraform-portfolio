#### https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/secretsmanager_secret_rotation.html

resource "aws_secretsmanager_secret_rotation" "rotation" {
  secret_id          = var.secret_id
  rotation_lambda_arn = var.rotation_lambda_arn
  rotation_rules {
    automatically_after_days = var.automatically_after_days
    duration = var.duration
  }
}