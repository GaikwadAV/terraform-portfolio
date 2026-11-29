
# SECRET MANAGER ROTATION
#### https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/secretsmanager_secret_rotation.html


variable "secret_id" {
  description = "Specifies the secret to which you want to add a new version."
  type = any
  default = ""
}
variable "rotation_lambda_arn" {
  description = "Specifies the ARN of the Lambda function that can rotate the secret."
  type = string
  default = ""
}

variable "automatically_after_days" {
  description = "Specifies the ARN of the Lambda function that can rotate the secret."
  type = number
  default = 30
}

variable "duration" {
  description = "The length of the rotation window in hours. For example, 3h for a three hour window."
  type = string
  default = ""
}

variable "schedule_expression" {
  description = "A cron() or rate() expression that defines the schedule for rotating your secret. Either automatically_after_days or schedule_expression must be specified."
  type = string
  default = ""
}