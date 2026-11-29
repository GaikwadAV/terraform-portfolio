#https://registry.terraform.io/modules/terraform-aws-modules/s3-bucket/aws/latest
module "s3_bucket" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "~> 3.0.1"

  ###  Insert the required variables here ###
  bucket = var.bucket
  acl = var.acl
  control_object_ownership = var.control_object_ownership
  object_ownership = var.object_ownership
  grant = var.grant
  restrict_public_buckets = var.restrict_public_buckets
  block_public_acls = var.block_public_acls
  block_public_policy = var.block_public_policy
  ignore_public_acls = var.ignore_public_acls
  versioning = var.versioning
  server_side_encryption_configuration = var.server_side_encryption_configuration
  lifecycle_rule = var.lifecycle_rule
  logging = var.logging
  replication_configuration = var.replication_configuration
  tags = var.tags

}
