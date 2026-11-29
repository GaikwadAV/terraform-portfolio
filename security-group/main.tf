##THIS ROOT MODULE OF SECURITY GROUP IS USED ONLY WHEN YOU ARE CREATING CUSTOM RULE BASED SG
#https://github.com/terraform-aws-modules/terraform-aws-security-group/tree/v4.8.0
#https://registry.terraform.io/modules/terraform-aws-modules/security-group/aws
# Ingress Rules : https://github.com/terraform-aws-modules/terraform-aws-security-group/blob/master/rules.tf
module "security_group" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "~> 4.9.0"
  name        = var.name
  use_name_prefix = var.use_name_prefix
  description = var.description
  vpc_id      = var.vpc_id

  ingress_cidr_blocks      = var.ingress_cidr_blocks
  ingress_rules            = var.ingress_rules
  ingress_with_cidr_blocks = var.ingress_with_cidr_blocks
  ingress_with_ipv6_cidr_blocks = var.ingress_with_ipv6_cidr_blocks
  ingress_ipv6_cidr_blocks = var.ingress_ipv6_cidr_blocks
  egress_with_ipv6_cidr_blocks = var.egress_with_ipv6_cidr_blocks
  egress_cidr_blocks = var.egress_cidr_blocks
  egress_with_cidr_blocks = var.egress_with_cidr_blocks
  ingress_with_self = var.ingress_with_self
  ingress_with_source_security_group_id = var.ingress_with_source_security_group_id
  egress_with_self = var.egress_with_self
  egress_with_source_security_group_id = var.egress_with_source_security_group_id
  ingress_prefix_list_ids = var.ingress_prefix_list_ids
  egress_prefix_list_ids = var.egress_prefix_list_ids
  egress_rules = var.egress_rules
  egress_ipv6_cidr_blocks = var.egress_ipv6_cidr_blocks
  /*Example:
  [  
    {
      from_port   = 8080
      to_port     = 8090
      protocol    = "tcp"
      description = "User-service ports"
      cidr_blocks = "10.10.0.0/16"
    },
    {
      rule        = "postgresql-tcp"
      cidr_blocks = "0.0.0.0/0"
    },
  ]
  */
  
  tags = var.tags
  create_timeout = var.create_timeout
  delete_timeout = var.delete_timeout
}
