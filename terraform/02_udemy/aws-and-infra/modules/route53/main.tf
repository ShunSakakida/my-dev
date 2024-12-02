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