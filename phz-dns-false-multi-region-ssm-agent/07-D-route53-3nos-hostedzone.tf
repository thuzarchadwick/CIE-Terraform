###############################################################
# VIRGINIA PRIVATE HOSTED ZONE
###############################################################

resource "aws_route53_zone" "virginia_hub_services" {
  provider = aws.virginia

  name = "us-east-1.amazonaws.com"

  vpc {
    vpc_id = aws_vpc.virginia_hub_vpc.id
  }

  lifecycle {
    ignore_changes = [vpc]
  }

  tags = {
    Name        = "${var.virginia_hub_prefix}-services-zone"
    environment = var.virginia_hub_environment
  }
}

###############################################################
# VIRGINIA SSM RECORD
###############################################################

resource "aws_route53_record" "virginia_hub_ssm_record" {
  provider = aws.virginia

  zone_id = aws_route53_zone.virginia_hub_services.zone_id
  name    = "ssm"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.virginia_hub_ssm.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.virginia_hub_ssm.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}

###############################################################
# VIRGINIA SSM MESSAGES RECORD
###############################################################

resource "aws_route53_record" "virginia_hub_ssmmessages_record" {
  provider = aws.virginia

  zone_id = aws_route53_zone.virginia_hub_services.zone_id
  name    = "ssmmessages"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.virginia_hub_ssm_messages.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.virginia_hub_ssm_messages.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}

###############################################################
# VIRGINIA S3 APEX RECORD
###############################################################

resource "aws_route53_record" "virginia_hub_s3_record" {
  provider = aws.virginia

  zone_id = aws_route53_zone.virginia_hub_services.zone_id
  name    = "s3"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.virginia_hub_s3.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.virginia_hub_s3.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}

###############################################################
# VIRGINIA S3 WILDCARD RECORD
###############################################################

resource "aws_route53_record" "virginia_hub_s3_wildcard_record" {
  provider = aws.virginia

  zone_id = aws_route53_zone.virginia_hub_services.zone_id
  name    = "*.s3"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.virginia_hub_s3.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.virginia_hub_s3.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}
###############################################################
# VIRGINIA SPOKE 01 ASSOCIATION
###############################################################

resource "aws_route53_zone_association" "virginia_spoke_01" {
  provider = aws.virginia

  zone_id = aws_route53_zone.virginia_hub_services.zone_id
  vpc_id  = aws_vpc.virginia_spoke_01_vpc.id
}

###############################################################
# VIRGINIA SPOKE 02 ASSOCIATION
###############################################################

resource "aws_route53_zone_association" "virginia_spoke_02" {
  provider = aws.virginia

  zone_id = aws_route53_zone.virginia_hub_services.zone_id
  vpc_id  = aws_vpc.virginia_spoke_02_vpc.id
}
###############################################################
# OHIO PRIVATE HOSTED ZONE
###############################################################

resource "aws_route53_zone" "ohio_hub_services" {
  provider = aws.ohio

  name = "us-east-2.amazonaws.com"

  vpc {
    vpc_id = aws_vpc.ohio_hub_vpc.id
  }

  lifecycle {
    ignore_changes = [vpc]
  }

  tags = {
    Name        = "${var.ohio_hub_prefix}-services-zone"
    environment = var.ohio_hub_environment
  }
}

###############################################################
# OHIO SSM RECORD
###############################################################

resource "aws_route53_record" "ohio_hub_ssm_record" {
  provider = aws.ohio

  zone_id = aws_route53_zone.ohio_hub_services.zone_id
  name    = "ssm"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.ohio_hub_ssm.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.ohio_hub_ssm.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}

###############################################################
# OHIO SSM MESSAGES RECORD
###############################################################

resource "aws_route53_record" "ohio_hub_ssmmessages_record" {
  provider = aws.ohio

  zone_id = aws_route53_zone.ohio_hub_services.zone_id
  name    = "ssmmessages"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.ohio_hub_ssm_messages.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.ohio_hub_ssm_messages.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}
###############################################################
# OHIO SPOKE 01 ASSOCIATION
###############################################################

resource "aws_route53_zone_association" "ohio_spoke_01" {
  provider = aws.ohio

  zone_id = aws_route53_zone.ohio_hub_services.zone_id
  vpc_id  = aws_vpc.ohio_spoke_01_vpc.id
}

###############################################################
# OHIO SPOKE 02 ASSOCIATION
###############################################################

resource "aws_route53_zone_association" "ohio_spoke_02" {
  provider = aws.ohio

  zone_id = aws_route53_zone.ohio_hub_services.zone_id
  vpc_id  = aws_vpc.ohio_spoke_02_vpc.id
}
###############################################################
# CANADA PRIVATE HOSTED ZONE
###############################################################

resource "aws_route53_zone" "canada_hub_services" {
  provider = aws.canada

  name = "ca-central-1.amazonaws.com"

  vpc {
    vpc_id = aws_vpc.canada_hub_vpc.id
  }

  lifecycle {
    ignore_changes = [vpc]
  }

  tags = {
    Name        = "${var.canada_hub_prefix}-services-zone"
    environment = var.canada_hub_environment
  }
}

###############################################################
# CANADA SSM RECORD
###############################################################

resource "aws_route53_record" "canada_hub_ssm_record" {
  provider = aws.canada

  zone_id = aws_route53_zone.canada_hub_services.zone_id
  name    = "ssm"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.canada_hub_ssm.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.canada_hub_ssm.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}

###############################################################
# CANADA SSM MESSAGES RECORD
###############################################################

resource "aws_route53_record" "canada_hub_ssmmessages_record" {
  provider = aws.canada

  zone_id = aws_route53_zone.canada_hub_services.zone_id
  name    = "ssmmessages"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.canada_hub_ssm_messages.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.canada_hub_ssm_messages.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}
###############################################################
# CANADA SPOKE 01 ASSOCIATION
###############################################################

resource "aws_route53_zone_association" "canada_spoke_01" {
  provider = aws.canada

  zone_id = aws_route53_zone.canada_hub_services.zone_id
  vpc_id  = aws_vpc.canada_spoke_01_vpc.id
}

###############################################################
# CANADA SPOKE 02 ASSOCIATION
###############################################################

resource "aws_route53_zone_association" "canada_spoke_02" {
  provider = aws.canada

  zone_id = aws_route53_zone.canada_hub_services.zone_id
  vpc_id  = aws_vpc.canada_spoke_02_vpc.id
}