resource "aws_cloudfront_distribution" "main" {
    # aliases = ["static.${var.domain_name}"]
    origin {
        domain_name = var.bucket_regional_domain_name
        origin_id   = local.origin_id
    }

    enabled             = true

    default_cache_behavior {
        allowed_methods  = ["GET", "HEAD"]
        cached_methods   = ["GET", "HEAD"]
        target_origin_id = local.origin_id

        viewer_protocol_policy = "allow-all"

        forwarded_values {
            query_string = false
            cookies {
                forward = "none"
            }
        }
    }

    restrictions {
        geo_restriction {
            restriction_type = "none"
        }
    }

    viewer_certificate {
        cloudfront_default_certificate = true
    }
}