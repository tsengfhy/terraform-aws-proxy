data "aws_route53_zone" "selected" {
  count = var.use_dns ? 1 : 0

  name = var.domain

  lifecycle {
    precondition {
      condition     = var.domain != null
      error_message = "`domain` must not be null when `use_dns` is `true`."
    }
  }
}

resource "aws_route53_record" "this" {
  count = var.use_dns ? 1 : 0

  zone_id = data.aws_route53_zone.selected[0].zone_id
  name    = var.name
  type    = "A"
  ttl     = 300
  records = [aws_spot_instance_request.this.public_ip]
}