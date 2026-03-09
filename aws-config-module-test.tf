terraform {
  backend "s3" {}
}


#Check if role exists
data "aws_iam_role" "existing_role" {
  count = 1
  name = "AWSServiceRoleForConfig"
}

#Create IAM role for AWS Config to assume
resource "aws_iam_service_linked_role" "config" { 
  count = length(data.aws_iam_role.existing_role) == 0 ? 1 : 0
  aws_service_name = "config.amazonaws.com"
}


#Setup AWS Config delivery channel to send config logs to S3 bucket
resource "aws_config_delivery_channel" "config_delivery_channel" {
  name           = "config_delivery_channel_experiment"
  s3_bucket_name = var.central_audit_bucket
}

#Setup AWS Config configuration recorder
resource "aws_config_configuration_recorder" "config_recorder" {
  name     = "config-recorder-${var.git}-${var.state}"
  role_arn = "arn:aws:iam::${var.account_id}:role/aws-service-role/config.amazonaws.com/AWSServiceRoleForConfig"


  recording_group {
    all_supported = true
    include_global_resource_types = true
  }
  recording_mode {
    recording_frequency = "CONTINUOUS"
  }
}

#start the configuration recorder
resource "aws_config_configuration_recorder_status" "config_recorder_status" {
  name    = aws_config_configuration_recorder.config_recorder.name
  is_enabled = var.is_enabled
}