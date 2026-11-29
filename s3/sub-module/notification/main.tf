##https://github.com/terraform-aws-modules/terraform-aws-s3-bucket/blob/v3.15.1/modules/notification/main.tf
module "s3_bucket_notification" {
  source  = "terraform-aws-modules/s3-bucket/aws//modules/notification"
  version = "~> 3.15.1"

  create = var.create
  create_sns_policy = var.create_sns_policy
  create_sqs_policy = var.create_sqs_policy
  bucket = var.bucket
  bucket_arn = var.bucket_arn
  eventbridge = var.eventbridge
  lambda_notifications = var.lambda_notifications
  sqs_notifications = var.sqs_notifications
  sns_notifications = var.sns_notifications
  
}

