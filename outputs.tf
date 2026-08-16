output "cloudfront_domain" {
  value = aws_cloudfront_distribution.static_web_distribution.domain_name
  description = "The url of ur cloudfront"
}

output "s3_bucket_name" {
  value = aws_s3_bucket.static_website_bucket.id
  description = "The name of the S3 bucket"
}