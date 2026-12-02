
# ==============================================================================
# ROUTE 53 - NETWORK SKELETON SPRINT 5
# Purpose: Public Ingress DNS and Internal VPC Service Discovery
# ==============================================================================


# ==============================================================================
# 1. PUBLIC HOSTED ZONE
# ==============================================================================

resource "aws_route53_zone" "public" {
  count = var.enable_route53_public_zone ? 1 : 0

  name          = var.public_domain_name
  comment       = "Public hosted zone for OT-MICROSERVICES external ingress"
  force_destroy = false

  tags = merge(local.common_tags, {
    Name = "${var.name}-route53-public-zone"
  })
}


# ==============================================================================
# 2. PRIVATE HOSTED ZONE
# ==============================================================================

resource "aws_route53_zone" "private" {
  count = var.enable_route53_private_zone ? 1 : 0

  name          = var.private_domain_name
  comment       = "Private hosted zone for OT-MICROSERVICES internal services"
  force_destroy = false

  vpc {
    vpc_id = aws_vpc.main.id
  }

  tags = merge(local.common_tags, {
    Name = "${var.name}-route53-private-zone"
  })
}


# ==============================================================================
# 3. PRIVATE DNS SERVICE RECORDS
# ==============================================================================

resource "aws_route53_record" "private" {
  for_each = var.enable_route53_private_zone ? var.private_dns_records : {}

  zone_id = aws_route53_zone.private[0].zone_id

  name = "${each.key}.${var.private_domain_name}"
  type = "A"
  ttl  = each.value.ttl

  records = [
    each.value.ip
  ]
}
