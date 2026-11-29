#https://registry.terraform.io/modules/terraform-aws-modules/ec2-instance/aws/latest
module "ec2_complete" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "~> 3.5.0"

  name                        = var.name 
  ami                         = var.ami
  instance_type               = var.instance_type
  #availability_zone           = var.availability_zone
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.vpc_security_group_ids
  associate_public_ip_address = var.associate_public_ip_address
  user_data_base64 = var.user_data_base64
  key_name = var.key_name
  private_ip                  = var.private_ip
  iam_instance_profile = var.iam_instance_profile
  enable_volume_tags = true
  disable_api_termination = var.disable_api_termination
  ebs_optimized = var.ebs_optimized
  root_block_device = [
    {
      encrypted   = true
      volume_type = "gp3"
      volume_size = var.root_volume_size
    },
  ]
  volume_tags = var.volume_tags
  ebs_block_device = var.ebs_block_device
  /*
  [
    {
      device_name = "/dev/sdf"
      volume_type = "gp3"
      volume_size = 5
      throughput  = 200
      encrypted   = true
    }
  ]
*/

  metadata_options = {
    http_endpoint               = "enabled"
    http_tokens                 = var.metadata_options_version
    http_put_response_hop_limit = 8
    instance_metadata_tags      = "enabled"
  }

  tags = var.tags

  ## IPV6 RELATED VARIABLES
  ipv6_address_count = var.ipv6_address_count
  ipv6_addresses = var.ipv6_addresses
}

