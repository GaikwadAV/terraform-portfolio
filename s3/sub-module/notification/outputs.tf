#https://github.com/terraform-aws-modules/terraform-aws-s3-bucket/blob/v3.15.1/modules/notification/main.tf
output "s3_bucket_notification_id" {
  description = "ID of S3 bucket"
  value       = module.s3_bucket_notification.s3_bucket_notification_id
}