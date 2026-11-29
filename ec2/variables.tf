
variable "name" {
  description = "Name of the EC2 instance"
  type        = string
}

variable "ami" {
  description = "AMI ID"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "availability_zone" {
  description = "Availability Zone"
  type        = string
  default     = null
}

variable "subnet_id" {
  description = "Subnet ID"
  type        = string
}

variable "vpc_security_group_ids" {
  description = "Security Group IDs"
  type        = list(string)
  default     = []
}

variable "associate_public_ip_address" {
  description = "Associate a public IP address"
  type        = bool
  default     = false
}

variable "user_data_base64" {
  description = "Base64 encoded user data"
  type        = string
  default     = null
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
  default     = null
}

variable "private_ip" {
  description = "Private IP address"
  type        = string
  default     = null
}

variable "iam_instance_profile" {
  description = "IAM instance profile name"
  type        = string
  default     = null
}

variable "disable_api_termination" {
  description = "Enable EC2 termination protection"
  type        = bool
  default     = false
}

variable "ebs_optimized" {
  description = "Enable EBS optimization"
  type        = bool
  default     = false
}

variable "enable_volume_tags" {
  description = "Enable volume tags"
  type        = bool
  default     = true
}

# Root EBS volume

variable "root_volume_encrypted" {
  description = "Encrypt the root volume"
  type        = bool
  default     = true
}

variable "root_volume_type" {
  description = "Root volume type"
  type        = string
  default     = "gp3"
}

variable "root_volume_size" {
  description = "Root volume size in GB"
  type        = number
  default     = 20
}

variable "root_volume_iops" {
  description = "Root volume IOPS"
  type        = number
  default     = null
}

variable "root_volume_throughput" {
  description = "Root volume throughput in MiB/s"
  type        = number
  default     = null
}

variable "root_volume_kms_key_id" {
  description = "KMS key ID for root volume encryption"
  type        = string
  default     = null
}

# Additional EBS volumes

variable "ebs_volumes" {
  description = "Additional EBS volumes"

  type = map(object({
    device_name                    = string
    size                           = optional(number)
    type                           = optional(string, "gp3")
    encrypted                      = optional(bool, true)
    iops                           = optional(number)
    throughput                     = optional(number)
    kms_key_id                     = optional(string)
    snapshot_id                    = optional(string)
    final_snapshot                 = optional(bool)
    multi_attach_enabled           = optional(bool)
    volume_initialization_rate     = optional(number)
    outpost_arn                    = optional(string)
    tags                           = optional(map(string), {})
    force_detach                   = optional(bool)
    skip_destroy                   = optional(bool)
    stop_instance_before_detaching = optional(bool)
  }))

  default = {}
}

variable "volume_tags" {
  description = "Tags for EBS volumes"
  type        = map(string)
  default     = {}
}

# Instance metadata

variable "metadata_options_version" {
  description = "IMDS token requirement"
  type        = string
  default     = "required"

  validation {
    condition     = contains(["optional", "required"], var.metadata_options_version)
    error_message = "metadata_options_version must be optional or required."
  }
}

variable "metadata_hop_limit" {
  description = "IMDS response hop limit"
  type        = number
  default     = 1
}

# IPv6

variable "ipv6_address_count" {
  description = "Number of IPv6 addresses"
  type        = number
  default     = null
}

variable "ipv6_addresses" {
  description = "Specific IPv6 addresses"
  type        = list(string)
  default     = null
}

# Tags

variable "tags" {
  description = "Tags for the EC2 instance"
  type        = map(string)
  default     = {}
}
