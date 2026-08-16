resource "aws_s3_bucket" "static_website_bucket" {
  bucket = "bm-website-bucket0708"
  force_destroy = true
}

resource "aws_s3_bucket_public_access_block" "block_access" {
  bucket = aws_s3_bucket.static_website_bucket.id

  block_public_acls = true
  block_public_policy = true
  ignore_public_acls = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_website_configuration" "static_web_config" {
  bucket = aws_s3_bucket.static_website_bucket.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

resource "aws_s3_bucket_policy" "cloudfront_access_policy" {
  bucket = aws_s3_bucket.static_website_bucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement =[{
        Sid = "AllowCloudfrontAccess"
        Effect = "Allow"
        Principal = {
            Service = "cloudfront.amazonaws.com"
        }
        Action = "s3:GetObject"
        Resource = "${aws_s3_bucket.static_website_bucket.arn}/*"
        Conditiion =  {
            StringEquals = {
                "AWS:SourceArn" = aws_cloudfront_distribution.static_web_distribution.arn
            }
        }
    }]
  })
}
