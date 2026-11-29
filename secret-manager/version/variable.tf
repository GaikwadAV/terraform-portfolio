##VARIABLE SECRET MANAGER VERSION

####https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/secretsmanager_secret_version


variable "secret_id" {
  description = "Specifies the secret to which you want to add a new version."
  type        = any
  default     = ""
}

variable "secret_version" {
  description = "Specifies the secret string and secret binary"
  type = object({
    secret_string = optional(string)
    secret_binary = optional(string)
  })
  default = {}
}

variable "version_stages" {
  description = "Specifies a list of staging labels that are attached to this version of the secret."
  default = ["AWSCURRENT", "PREVIOUS"]
}