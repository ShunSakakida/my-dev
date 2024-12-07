resource "aws_route53_zone" "main" {
  name = var.domain_name
  # パブリックホストゾーン
}

resource "aws_route53_record" "a_record" {
  zone_id = aws_route53_zone.main.zone_id
  name    = var.domain_name
  type    = "A"
  ttl     = 300
  records = [var.server_ip]

}

# ACMのドメイン検証のCNAMEレコードを作成
resource "aws_route53_record" "cname_records" {

  zone_id = aws_route53_zone.main.zone_id
  name    = local.first_domain_validation_option.resource_record_name
  type    = local.first_domain_validation_option.resource_record_type
  ttl     = 300
  records = [local.first_domain_validation_option.resource_record_value]
  
  # 同じ値の場合にエラー
  # mapを作成
  # for_each = {
  #   for dvo in var.domain_validation_options : dvo.domain_name => {
  #     name   = dvo.resource_record_name
  #     type   = dvo.resource_record_type
  #     record = dvo.resource_record_value
  #   }
  # }

  # zone_id = aws_route53_zone.main.zone_id
  # name    = each.value.name
  # type    = each.value.type
  # ttl     = 300
  # records = [each.value.record]


}

# cloudfrontのCNAMEレコードを作成
# ルーティング
#  alias：static.mydev-webkida.com → distribution：cloudfrontのドメイン
# ↓
# cloudfrontでは設定したオリジンからデータを取得
resource "aws_route53_record" "cloudfront_cname_record" {
  zone_id = aws_route53_zone.main.zone_id
  name    = var.cloudfront_alias_domain_name
  type    = "CNAME"
  ttl     = 300
  records = [var.cloudfront_distribution_domain_name]
}
