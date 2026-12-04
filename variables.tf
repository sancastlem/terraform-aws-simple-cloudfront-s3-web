variable "name" {
  description = "Name of the application"
}

variable "route53_zone_id" {
  description = "Route 53 zone id"
}

variable "environment" {
  description = "Environment [dev, pre, prod]"
}

variable "ssl_arn" {
  description = "Arn of the ssl certificate"
}

variable "url" {
  description = "Url of the app"
  type = list(string)
  default = []
}

variable "cloudfront_origin_path" {
  description = "Root path in the bucket for the cloudfront"
  default     = ""
}

variable "acl_name" {
  description = "Canned ACL"
  default     = "public-read"
}

variable "versioning_status" {
  description = "Versioning status of your S3 bucket"
  default     = "Suspended"
}

variable "index_document_website" {
  description = "Index document suffix of your website"
  default     = "index.html"
}

variable "error_document_website" {
  description = "Error document key of your website"
  default     = "index.html"
}

variable "force_destroy" {
  description = "Boolean value to force destroy the bucket"
  default     = true
}

variable "cloudfront_status" {
  description = "Boolean value to enable or disable Cloudfront"
  default     = true
}

variable "response_headers_policy_id" {
  description = "String value to insert a Security Policy Headers ID value"
  default     = ""
}

variable "http_version" {
  description = "String value to insert HTTP version supported"
  default = "http2"
}

variable "price_class" {
  description = "String value to insert a Price Class to this distribution"
  default = "PriceClass_100"
}

variable "enable_logging" {
  description = "Enable CloudFront access logging (v2) to an existing S3 bucket"
  type        = bool
  default     = false
}

variable "logging_destination_bucket_arn" {
  description = "ARN of the S3 bucket that receives the logs. Required if enable_logging = true."
  type        = string
  default     = ""
}

variable "logging_output_format" {
  description = "Output format for the delivered access logs (w3c, json, parquet, plain, raw)"
  type        = string
  default     = "w3c"
}

variable "logging_s3_suffix_path" {
  description = "Suffix path after AWSLogs/<account-id>/CloudFront/, to separate sites sharing a bucket"
  type        = string
  default     = "/{DistributionId}"
}

variable "logging_record_fields" {
  description = "Access log fields to deliver, in order. null = CloudFront defaults"
  type        = list(string)
  default     = null
}

variable "logging_hive_compatible_path" {
  description = "Use Hive-compatible S3 paths (key=value) for the delivered logs"
  type        = bool
  default     = false
}
