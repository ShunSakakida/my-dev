resource "aws_cloudfront_distribution" "main" {
    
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
    # Alternative Domain Name System (CNAME)を使用してカスタムドメインを設定する
    # ACMを設定しないといけない
    # viewer_certificate {
    #     acm_certificate_arn      = var.acm_certificate_arn // ACM証明書のARNを指定
    #     ssl_support_method       = "sni-only"
    #     minimum_protocol_version = "TLSv1.2_2018"
    # }
    # aliases = ["static.${var.domain_name}"]
}