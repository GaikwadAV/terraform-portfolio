
module "security_group" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "~> 6.0.0"

  name            = var.name
  use_name_prefix = var.use_name_prefix
  description     = var.description
  vpc_id          = var.vpc_id

  # Custom ingress rules
  ingress_rules = var.ingress_rules

  # Custom egress rules
  egress_rules = var.egress_rules

  # Avoid removing rules managed outside this module.
  enable_exclusive_rules = false

  tags = merge(
    var.tags,
    {
      Name = var.name
    }
  )

  timeouts = {
    create = var.create_timeout
    delete = var.delete_timeout
  }
}



###Example

# module "app_sg" {
#   source = "git::https://github.com/GaikwadAV/terraform-portfolio.git//security-group?ref=feature-terraform-modules"

#   name        = "rama-review-app-sg"
#   description = "Security Group for Rama Review application"
#   vpc_id      = module.vpc.vpc_id

#   use_name_prefix = true

#   ingress_rules = {
#     https = {
#       from_port   = 443
#       to_port     = 443
#       ip_protocol = "tcp"
#       cidr_ipv4   = "0.0.0.0/0"
#       description = "Allow HTTPS traffic"
#     }

#     ssh = {
#       from_port   = 22
#       to_port     = 22
#       ip_protocol = "tcp"
#       cidr_ipv4   = "YOUR_PUBLIC_IP/32"
#       description = "Allow SSH from admin IP"
#     }
#   }

#   egress_rules = {
#     all = {
#       ip_protocol = "-1"
#       cidr_ipv4   = "0.0.0.0/0"
#       description = "Allow outbound traffic"
#     }
#   }

#   tags = {
#     Environment = "review"
#     Project     = "rama-review"
#     ManagedBy   = "terraform"
#   }
# }

