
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
    encrypted  = var.root_volume_encrypted
    type       = var.root_volume_type
    size       = var.root_volume_size
    iops       = var.root_volume_iops
    throughput = var.root_volume_throughput
    kms_key_id = var.root_volume_kms_key_id
  }

  # Additional EBS volumes
  ebs_volumes = var.ebs_volumes

  volume_tags = var.volume_tags

  # Instance metadata configuration
  metadata_options = {
    http_endpoint               = "enabled"
    http_tokens                 = var.metadata_options_version
    http_put_response_hop_limit = var.metadata_hop_limit
    instance_metadata_tags      = "enabled"
  }

  # Tags
  tags = var.tags

  # IPv6 configuration
  ipv6_address_count = var.ipv6_address_count
  ipv6_addresses     = var.ipv6_addresses
}
