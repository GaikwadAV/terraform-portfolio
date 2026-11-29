
module "ec2_complete" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "~> 6.4.0"

  # Basic configuration
  name          = var.name
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  vpc_security_group_ids      = var.vpc_security_group_ids
  associate_public_ip_address = var.associate_public_ip_address

  # Instance configuration
  availability_zone       = var.availability_zone
  key_name                = var.key_name
  private_ip              = var.private_ip
  iam_instance_profile    = var.iam_instance_profile
  user_data_base64        = var.user_data_base64
  disable_api_termination = var.disable_api_termination
  ebs_optimized           = var.ebs_optimized

  # Root EBS volume
  enable_volume_tags = true

  root_block_device = {
    encrypted = true
    type      = "gp3"
    size      = var.root_volume_size
  }

  # Additional EBS volumes
  ebs_volumes = var.ebs_volumes

  volume_tags = var.volume_tags

  # Instance metadata configuration
  metadata_options = {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
    instance_metadata_tags      = "enabled"
  }

  # Tags
  tags = var.tags

  # IPv6 configuration
  ipv6_address_count = var.ipv6_address_count
  ipv6_addresses     = var.ipv6_addresses
}
