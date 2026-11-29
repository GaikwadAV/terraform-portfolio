
#### PLEASE REFER FOR MORE INFORMATION https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ebs_volume
#### PLEASE REFER FOR MORE INFORMATION https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/volume_attachment

variable "availability_zone" {
  type = string
  description = "availablity zone for ebs volume to be created"
  default = ""
}

variable "size" {
  type = number
  description = "size for ebs volume to be created"
  default = null
}

variable "type" {
  type = string
  description = "type standard/gp3/gp3/io1/io2/sc1/st1 for ebs volume to be created"
  default = "gp3"
}

variable "device_name" {
  type = string
  description = "device name /sdf /sdg etc.. for ebs volume to be created"
  default = ""
}

variable "instance_id" {
  type = string
  description = "instance id to ebs volume to be attached"
  default = ""
}

variable "tags" {
  description = "A mapping of tags to assign to the ebs volume createde"
  type        = map(string)
  default     = {}
}

variable "snapshot_id" {
  type = string
  description = "Snapshot id to be used to create an ebs volume"
  default = ""
}

variable "iops" {
  type = string
  description = "(Optional) The amount of IOPS to provision for the disk. Only valid for type of io1, io2 or gp3."
  default = null
}

variable "throughput" {
  type = string
  description = "(Optional) The throughput that the volume supports, in MiB/s. Only valid for type of gp3."
  default = null
}

variable "kms_key_id" {
  type = string
  description = "KMS key id to be used to create an ebs volume"
  default = ""
}

variable "encrypted" {
  type = bool
  description = "encrypted value used to create an ebs volume"
  default = true
}