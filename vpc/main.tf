##https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws/latest
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.8.0"

  name                  = var.name
  cidr                  = var.cidr
  secondary_cidr_blocks = var.secondary_cidr_blocks
  azs                   = var.azs
  tags                  = var.tags
  vpc_tags              = var.vpc_tags
  enable_dns_hostnames  = true
  enable_dns_support    = true

  ## VPC FLOW LOGS RELATED VARIABLES
  enable_flow_log           = var.enable_flow_log
  flow_log_destination_type = var.flow_log_destination_type
  flow_log_destination_arn  = var.flow_log_destination_arn
  flow_log_traffic_type     = var.flow_log_traffic_type

  # PUBLIC SUBNET RELATED VARIABLES
  public_subnets               = var.public_subnets
  public_subnet_suffix         = var.public_subnet_suffix
  public_subnet_tags           = var.public_subnet_tags
  public_route_table_tags      = var.public_route_table_tags
  public_dedicated_network_acl = var.public_dedicated_network_acl
  public_acl_tags              = var.public_acl_tags
  map_public_ip_on_launch      = var.map_public_ip_on_launch

  #INTERNET GATEWAY RELATED VARIABLES
  create_igw = var.create_igw
  igw_tags   = var.igw_tags

  #VPN RELATED VARIABLES
  enable_vpn_gateway = var.enable_vpn_gateway
  amazon_side_asn    = var.amazon_side_asn
  customer_gateways  = var.customer_gateways
  vpn_gateway_tags   = var.vpn_gateway_tags

  # PRIVATE SUBNET RELATED VARIABLES
  private_subnets               = var.private_subnets
  private_subnet_suffix         = var.private_subnet_suffix
  private_subnet_tags           = var.private_subnet_tags
  private_route_table_tags      = var.private_route_table_tags
  private_dedicated_network_acl = var.private_dedicated_network_acl
  private_acl_tags              = var.private_acl_tags

  # NAT GATEWAY RELATED VARIABLES
  enable_nat_gateway                 = var.enable_nat_gateway
  single_nat_gateway                 = var.single_nat_gateway
  one_nat_gateway_per_az             = var.one_nat_gateway_per_az
  nat_gateway_destination_cidr_block = var.nat_gateway_destination_cidr_block
  reuse_nat_ips                      = var.reuse_nat_ips
  external_nat_ip_ids                = var.external_nat_ip_ids
  nat_gateway_tags                   = var.nat_gateway_tags
  nat_eip_tags                       = var.nat_eip_tags

  # DATABASE SUBNET RELATED VARIABLES
  database_subnets                   = var.database_subnets
  database_subnet_suffix             = var.database_subnet_suffix
  database_subnet_tags               = var.database_subnet_tags
  create_database_subnet_route_table = var.create_database_subnet_route_table
  database_route_table_tags          = var.database_route_table_tags
  create_database_subnet_group       = var.create_database_subnet_group
  database_subnet_group_name         = var.database_subnet_group_name
  database_subnet_group_tags         = var.database_subnet_group_tags
  database_dedicated_network_acl     = var.database_dedicated_network_acl
  database_acl_tags                  = var.database_acl_tags

  # ELASTICACHE SUBNET RELATED VARIABLES
  elasticache_subnets                   = var.elasticache_subnets
  elasticache_subnet_suffix             = var.elasticache_subnet_suffix
  elasticache_subnet_tags               = var.elasticache_subnet_tags
  create_elasticache_subnet_route_table = var.create_elasticache_subnet_route_table
  elasticache_route_table_tags          = var.elasticache_route_table_tags
  create_elasticache_subnet_group       = var.create_elasticache_subnet_group
  elasticache_subnet_group_name         = var.elasticache_subnet_group_name
  elasticache_subnet_group_tags         = var.elasticache_subnet_group_tags
  elasticache_dedicated_network_acl     = var.elasticache_dedicated_network_acl
  elasticache_acl_tags                  = var.elasticache_acl_tags

  ##IPV6 RELATED VARIABLES
  enable_ipv6                                        = var.enable_ipv6
  private_subnet_ipv6_prefixes                       = var.private_subnet_ipv6_prefixes
  public_subnet_ipv6_prefixes                        = var.public_subnet_ipv6_prefixes
  database_subnet_ipv6_prefixes                      = var.database_subnet_ipv6_prefixes
  elasticache_subnet_ipv6_prefixes                   = var.elasticache_subnet_ipv6_prefixes
  private_subnet_assign_ipv6_address_on_creation     = var.private_subnet_assign_ipv6_address_on_creation
  public_subnet_assign_ipv6_address_on_creation      = var.public_subnet_assign_ipv6_address_on_creation
  database_subnet_assign_ipv6_address_on_creation    = var.database_subnet_assign_ipv6_address_on_creation
  elasticache_subnet_assign_ipv6_address_on_creation = var.elasticache_subnet_assign_ipv6_address_on_creation

}

#ADDITIONAL BLOCK FOR THE CREATION OF TRANSIT GATEWAY SUBNETS WHICH IS NOT SUPPORTED IN THE PUBLIC MODULE
# Transit Gateway subnets
resource "aws_subnet" "tgw" {
  count = var.enable_tgw && var.create_tgw_subnets ? length(var.tgw_subnets) : 0

  vpc_id               = module.vpc.vpc_id
  cidr_block           = var.tgw_subnets[count.index]
  availability_zone    = length(regexall("^[a-z]{2}-", var.azs[count.index])) > 0 ? var.azs[count.index] : null
  availability_zone_id = length(regexall("^[a-z]{2}-", var.azs[count.index])) == 0 ? var.azs[count.index] : null

  tags = merge(var.tags, var.tgw_subnet_tags, {
    Name        = "${var.name}-tgw-${var.azs[count.index]}"
    application = "transit-gateway"
  })
}

# TGW route tables
resource "aws_route_table" "tgw" {
  count = var.network_egress_vpc && length(var.tgw_subnets) > 0 ? length(var.tgw_subnets) : var.create_tgw_subnets ? 1 : 0

  vpc_id = module.vpc.vpc_id

  tags = merge(
    var.tags,
    {
      Name = var.network_egress_vpc ? "${var.name}-tgw-${var.azs[count.index]}" : "${var.name}-tgw"
    }
  )
}

# Default route to Transit Gateway for non-egress VPCs
resource "aws_route" "tgw_subnets_to_tgw" {
  count = (
    var.enable_tgw &&
    var.create_tgw_subnets &&
    !var.network_egress_vpc
  ) ? 1 : 0

  route_table_id         = aws_route_table.tgw[0].id
  destination_cidr_block = "0.0.0.0/0"
  transit_gateway_id     = var.transit_gateway_id

  timeouts {
    create = "5m"
  }
}

# Default route to Network Firewall for egress VPCs
resource "aws_route" "tgw_subnets_to_nfw" {
  count = (
    var.enable_tgw &&
    var.create_tgw_subnets &&
    var.network_egress_vpc
  ) ? length(var.tgw_subnets) : 0

  route_table_id         = aws_route_table.tgw[count.index].id
  destination_cidr_block = "0.0.0.0/0"
  vpc_endpoint_id        = var.nfw_vpc_endpoint_ids[count.index]

  timeouts {
    create = "5m"
  }

  lifecycle {
    precondition {
      condition     = length(var.nfw_vpc_endpoint_ids) == length(var.tgw_subnets)
      error_message = "The number of Network Firewall endpoint IDs must match the number of TGW subnets."
    }
  }
}

# Associate TGW subnets with route tables
resource "aws_route_table_association" "tgw" {
  count = var.enable_tgw && var.create_tgw_subnets ? length(var.tgw_subnets) : 0

  subnet_id = aws_subnet.tgw[count.index].id

  route_table_id = var.network_egress_vpc ? aws_route_table.tgw[count.index].id : aws_route_table.tgw[0].id
}

# TGW subnet network ACL
resource "aws_network_acl" "tgw" {
  count = var.enable_tgw && var.create_tgw_subnets && length(var.tgw_subnets) > 0 ? 1 : 0

  vpc_id     = module.vpc.vpc_id
  subnet_ids = aws_subnet.tgw[*].id

  tags = merge(var.tags, var.tgw_acl_tags, {
    Name        = "${var.name}-tgw-subnets"
    application = "transit-gateway"
  })
}

# Inbound ACL rules
resource "aws_network_acl_rule" "tgw_inbound" {
  count = var.enable_tgw && var.create_tgw_subnets ? length(var.tgw_inbound_acl_rules) : 0

  network_acl_id = aws_network_acl.tgw[0].id

  egress          = false
  rule_number     = var.tgw_inbound_acl_rules[count.index]["rule_number"]
  rule_action     = var.tgw_inbound_acl_rules[count.index]["rule_action"]
  from_port       = lookup(var.tgw_inbound_acl_rules[count.index], "from_port", null)
  to_port         = lookup(var.tgw_inbound_acl_rules[count.index], "to_port", null)
  icmp_code       = lookup(var.tgw_inbound_acl_rules[count.index], "icmp_code", null)
  icmp_type       = lookup(var.tgw_inbound_acl_rules[count.index], "icmp_type", null)
  protocol        = var.tgw_inbound_acl_rules[count.index]["protocol"]
  cidr_block      = lookup(var.tgw_inbound_acl_rules[count.index], "cidr_block", null)
  ipv6_cidr_block = lookup(var.tgw_inbound_acl_rules[count.index], "ipv6_cidr_block", null)
}

# Outbound ACL rules
resource "aws_network_acl_rule" "tgw_outbound" {
  count = var.enable_tgw && var.create_tgw_subnets ? length(var.tgw_outbound_acl_rules) : 0

  network_acl_id = aws_network_acl.tgw[0].id

  egress          = true
  rule_number     = var.tgw_outbound_acl_rules[count.index]["rule_number"]
  rule_action     = var.tgw_outbound_acl_rules[count.index]["rule_action"]
  from_port       = lookup(var.tgw_outbound_acl_rules[count.index], "from_port", null)
  to_port         = lookup(var.tgw_outbound_acl_rules[count.index], "to_port", null)
  icmp_code       = lookup(var.tgw_outbound_acl_rules[count.index], "icmp_code", null)
  icmp_type       = lookup(var.tgw_outbound_acl_rules[count.index], "icmp_type", null)
  protocol        = var.tgw_outbound_acl_rules[count.index]["protocol"]
  cidr_block      = lookup(var.tgw_outbound_acl_rules[count.index], "cidr_block", null)
  ipv6_cidr_block = lookup(var.tgw_outbound_acl_rules[count.index], "ipv6_cidr_block", null)
}

# Route private subnets through TGW in non-egress VPCs
resource "aws_route" "subnet_route_to_tgw" {
  count = (
    var.enable_tgw &&
    !var.network_egress_vpc
  ) ? length(module.vpc.private_route_table_ids) : 0

  route_table_id         = module.vpc.private_route_table_ids[count.index]
  destination_cidr_block = "0.0.0.0/0"
  transit_gateway_id     = var.transit_gateway_id

  timeouts {
    create = "5m"
  }
}