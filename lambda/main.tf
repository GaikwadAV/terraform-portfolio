
#### FOR FULL LIST OF MAIN FILE VISIT https://github.com/terraform-aws-modules/terraform-aws-lambda/blob/master/examples/complete/main.tf

module "lambda_function" {
  source  = "terraform-aws-modules/lambda/aws"
  version = "~> 4.12.1"

  create= var.create
  create_package  = var.create_package
  create_function  = var.create_function
  create_layer  = var.create_layer
  create_role  = var.create_role
  create_lambda_function_url  = var.create_lambda_function_url

  # Function
  lambda_at_edge  = var.lambda_at_edge
  function_name  = var.function_name
  handler  = var.handler
  runtime  = var.runtime
  lambda_role  = var.lambda_role
  description  = var.description
  code_signing_config_arn  = var.code_signing_config_arn
  layers  = var.layers
  architectures  = var.architectures
  memory_size  = var.memory_size
  ephemeral_storage_size  = var.ephemeral_storage_size
  publish  = var.publish
  reserved_concurrent_executions  = var.reserved_concurrent_executions
  timeout  = var.timeout
  dead_letter_target_arn  = var.dead_letter_target_arn
  environment_variables  = var.environment_variables
  tracing_mode  = var.tracing_mode
  vpc_subnet_ids  = var.vpc_subnet_ids
  vpc_security_group_ids  = var.vpc_security_group_ids
  tags  = var.tags
  s3_object_tags  = var.s3_object_tags
  s3_object_tags_only  = var.s3_object_tags_only
  package_type  = var.package_type
  image_uri  = var.image_uri
  image_config_entry_point  = var.image_config_entry_point
  image_config_command  = var.image_config_command
  image_config_working_directory  = var.image_config_working_directory
  snap_start  = var.snap_start
  replace_security_groups_on_destroy  = var.replace_security_groups_on_destroy
  replacement_security_group_ids  = var.replacement_security_group_ids

  # Function URL
  create_unqualified_alias_lambda_function_url  = var.create_unqualified_alias_lambda_function_url
  authorization_type  = var.authorization_type
  cors  = var.cors

  # Layer
  layer_name  = var.layer_name
  layer_skip_destroy  = var.layer_skip_destroy
  license_info  = var.license_info
  compatible_runtimes  = var.compatible_runtimes
  compatible_architectures  = var.compatible_architectures

  # Lambda Async Event Config
  create_async_event_config  = var.create_async_event_config
  create_current_version_async_event_config  = var.create_current_version_async_event_config
  create_unqualified_alias_async_event_config  = var.create_unqualified_alias_async_event_config
  maximum_event_age_in_seconds  = var.maximum_event_age_in_seconds
  maximum_retry_attempts  = var.maximum_retry_attempts
  destination_on_failure  = var.destination_on_failure
  destination_on_success  = var.destination_on_success

  # Provisioned Concurrency
  provisioned_concurrent_executions  = var.provisioned_concurrent_executions
  
  # Lambda Permissions (for allowed triggers)
  create_current_version_allowed_triggers  = var.create_current_version_allowed_triggers
  create_unqualified_alias_allowed_triggers  = var.create_unqualified_alias_allowed_triggers
  allowed_triggers  = var.allowed_triggers

  # Lambda Event Source Mapping
  event_source_mapping  = var.event_source_mapping

  # CloudWatch Logs
  use_existing_cloudwatch_log_group  = var.use_existing_cloudwatch_log_group
  cloudwatch_logs_retention_in_days  = var.cloudwatch_logs_retention_in_days
  cloudwatch_logs_kms_key_id  = var.cloudwatch_logs_kms_key_id
  cloudwatch_logs_tags  = var.cloudwatch_logs_tags

  # IAM
  role_name  = var.role_name
  role_description  = var.role_description
  role_path  = var.role_path
  role_force_detach_policies  = var.role_force_detach_policies
  role_permissions_boundary  = var.role_permissions_boundary
  role_tags  = var.role_tags

  # Policies
  policy_name  = var.policy_name
  attach_cloudwatch_logs_policy  = var.attach_cloudwatch_logs_policy
  attach_dead_letter_policy  = var.attach_dead_letter_policy
  attach_network_policy  = var.attach_network_policy
  attach_tracing_policy  = var.attach_tracing_policy
  attach_async_event_policy  = var.attach_async_event_policy
  attach_policy_json  = var.attach_policy_json
  attach_policy_jsons  = var.attach_policy_jsons
  attach_policy  = var.attach_policy
  attach_policies  = var.attach_policies
  policy_path  = var.policy_path
  number_of_policy_jsons  = var.number_of_policy_jsons
  number_of_policies  = var.number_of_policies
  attach_policy_statements  = var.attach_policy_statements
  trusted_entities  = var.trusted_entities
  assume_role_policy_statements  = var.assume_role_policy_statements
  policy_json  = var.policy_json
  policy_jsons  = var.policy_jsons
  policy  = var.policy
  policies  = var.policies
  policy_statements  = var.policy_statements
  file_system_arn  = var.file_system_arn
  file_system_local_mount_path  = var.file_system_local_mount_path

  # Build artifact settings
  artifacts_dir  = var.artifacts_dir
  s3_prefix  = var.s3_prefix
  ignore_source_code_hash  = var.ignore_source_code_hash
  local_existing_package  = var.local_existing_package
  s3_existing_package  = var.s3_existing_package
  store_on_s3  = var.store_on_s3
  s3_object_storage_class  = var.s3_object_storage_class
  s3_bucket  = var.s3_bucket
  s3_acl  = var.s3_acl
  s3_server_side_encryption  = var.s3_server_side_encryption
  source_path  = var.source_path
  hash_extra  = var.hash_extra
  build_in_docker  = var.build_in_docker
  docker_file  = var.docker_file
  docker_build_root  = var.docker_build_root
  docker_image  = var.docker_image
  docker_with_ssh_agent  = var.docker_with_ssh_agent
  docker_pip_cache  = var.docker_pip_cache
  docker_additional_options  = var.docker_additional_options
  docker_entrypoint  = var.docker_entrypoint
  recreate_missing_package  = var.recreate_missing_package
}