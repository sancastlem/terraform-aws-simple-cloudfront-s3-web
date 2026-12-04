terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      # aws_cloudwatch_log_delivery* (enable_logging) needs this version.
      version = ">= 6.0"
    }
  }
}
