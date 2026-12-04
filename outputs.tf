output "get_bucket_name" {
    value = aws_s3_bucket.web-s3-bucket.bucket
}

output "get_cloudfront_url" {
    value = aws_cloudfront_distribution.cloudfront_distribution.domain_name
}

output "get_cloudfront_distribution_id" {
    value = aws_cloudfront_distribution.cloudfront_distribution.id
}

output "get_log_delivery_source_arn" {
    description = "Delivery source ARN to allow (aws:SourceArn) in the destination bucket policy"
    value       = var.enable_logging ? aws_cloudwatch_log_delivery_source.cloudfront_access_logs[0].arn : null
}

output "get_log_delivery_destination_arn" {
    value = var.enable_logging ? aws_cloudwatch_log_delivery_destination.cloudfront_access_logs[0].arn : null
}