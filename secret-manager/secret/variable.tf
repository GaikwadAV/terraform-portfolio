
# VARIABLES SECRET MANAGER 
####https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/secretsmanager_secret.html


variable "description" {
  description = " Description of the secret."
  type        = string
  default     = ""
}

variable "kms_key_id" {
  description = "ARN or Id of the AWS KMS key to be used to encrypt the secret values in the versions stored in this secret."
  type        = string
  default     = ""
}

variable "name" {
  description = "The secret name can consist of uppercase letters, lowercase letters, digits, and any of the following characters: /_+=.@-"
  type        = string
  default     = ""
}

variable "policy" {
  description = " Valid JSON document representing a resource policy.Removing policy from your configuration or setting policy to null or an empty string will not delete the policy since it could have been set by aws_secretsmanager_secret_policy. To delete the policy, set it to {} (an empty JSON document)."
  type        = string
  default     = null
}

variable "recovery_window_in_days" {
  description = "Number of days that AWS Secrets Manager waits before it can delete the secret. This value can be 0 to force deletion without recovery or range from 7 to 30 days. The default value is 30."
  type        = number
  default     = 7
}

variable "force_overwrite_replica_secret" {
  description = "Accepts boolean value to specify whether to overwrite a secret with the same name in the destination Region."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Key-value map of user-defined tags that are attached to the secret."
  type        = map(string)
  default     = {}
}


