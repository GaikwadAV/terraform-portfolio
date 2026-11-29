
##SECRET MANAGER
####https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/secretsmanager_secret.html


resource "aws_secretsmanager_secret" "secret" {

  description                    = var.description
  kms_key_id                     = var.kms_key_id
  name                           = var.name
  policy                         = var.policy
  recovery_window_in_days        = var.recovery_window_in_days
  force_overwrite_replica_secret = var.force_overwrite_replica_secret
  tags                           = var.tags
}






