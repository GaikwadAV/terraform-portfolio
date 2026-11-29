##SECRET MANAGER VERSION

####https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/secretsmanager_secret_version


resource "aws_secretsmanager_secret_version" "secret_version" {
  secret_id     = var.secret_id
  secret_string = var.secret_version["secret_string"]
  secret_binary = var.secret_version["secret_binary"]
  version_stages = var.version_stages
}

# FOR EXAMPLE USAGE 

# module "my_secret_version" {
#   source    = ""
#   secret_id     = module.my_secret.secret_id
#   secret_version = {
#   secret_string = <<EOF
#   {
#   "username"   : "example_username",
#   "password"   : "example_password",
#   "tableName"  : "example_tablename"
# }
# EOF
# }
# }