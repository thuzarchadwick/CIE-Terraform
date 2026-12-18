
# resource "aws_route53_zone" "virginia_hub_s3" {
#   provider = aws.virginia

#   name = "s3.${var.virginia_hub_region}.amazonaws.com"

#   # Primary Hub VPC association
#   vpc {
#     vpc_id = aws_vpc.virginia_hub_vpc.id
#   }

#   # Manage additional VPC associations separately.
#   lifecycle {
#     ignore_changes = [vpc]
#   }

#   tags = {
#     Name        = "${var.virginia_hub_prefix}-s3-zone"
#     environment = var.virginia_hub_environment
#   }
# }
# ###############################################################
# # VIRGINIA S3 A RECORD
# ###############################################################

# resource "aws_route53_record" "virginia_hub_s3_record_01" {
#   provider = aws.virginia

#   zone_id = aws_route53_zone.virginia_hub_s3.zone_id
#   name    = "s3.${var.virginia_hub_region}.amazonaws.com"
#   type    = "A"

#   alias {
#     name                   = aws_vpc_endpoint.virginia_hub_s3.dns_entry[0].dns_name
#     zone_id                = aws_vpc_endpoint.virginia_hub_s3.dns_entry[0].hosted_zone_id
#     evaluate_target_health = false
#   }
# }

# ###############################################################
# # VIRGINIA SSM PRIVATE HOSTED ZONE
# ###############################################################

# resource "aws_route53_zone" "virginia_hub_ssm" {
#   provider = aws.virginia

#   name = "ssm.${var.virginia_hub_region}.amazonaws.com"

#   # Primary Hub VPC association
#   vpc {
#     vpc_id = aws_vpc.virginia_hub_vpc.id
#   }

#   # Additional VPC associations are managed separately.
#   lifecycle {
#     ignore_changes = [vpc]
#   }

#   tags = {
#     Name        = "${var.virginia_hub_prefix}-ssm-zone"
#     environment = var.virginia_hub_environment
#   }
# }

# ###############################################################
# # VIRGINIA SSM A RECORD
# ###############################################################

# resource "aws_route53_record" "virginia_hub_ssm_record" {
#   provider = aws.virginia

#   zone_id = aws_route53_zone.virginia_hub_ssm.zone_id
#   name    = "ssm.${var.virginia_hub_region}.amazonaws.com"
#   type    = "A"

#   alias {
#     name                   = aws_vpc_endpoint.virginia_hub_ssm.dns_entry[0].dns_name
#     zone_id                = aws_vpc_endpoint.virginia_hub_ssm.dns_entry[0].hosted_zone_id
#     evaluate_target_health = false
#   }
# }

# ###############################################################
# # VIRGINIA SSM MESSAGES PRIVATE HOSTED ZONE
# ###############################################################

# resource "aws_route53_zone" "virginia_hub_ssm_messages" {
#   provider = aws.virginia

#   name = "ssmmessages.${var.virginia_hub_region}.amazonaws.com"

#   # Primary Hub VPC association
#   vpc {
#     vpc_id = aws_vpc.virginia_hub_vpc.id
#   }

#   # Additional VPC associations are managed separately.
#   lifecycle {
#     ignore_changes = [vpc]
#   }

#   tags = {
#     Name        = "${var.virginia_hub_prefix}-ssm-messages-zone"
#     environment = var.virginia_hub_environment
#   }
# }

# ###############################################################
# # VIRGINIA SSM MESSAGES A RECORD
# ###############################################################

# resource "aws_route53_record" "virginia_hub_ssmmessages_record" {
#   provider = aws.virginia

#   zone_id = aws_route53_zone.virginia_hub_ssm_messages.zone_id
#   name    = "ssmmessages.${var.virginia_hub_region}.amazonaws.com"
#   type    = "A"

#   alias {
#     name                   = aws_vpc_endpoint.virginia_hub_ssm_messages.dns_entry[0].dns_name
#     zone_id                = aws_vpc_endpoint.virginia_hub_ssm_messages.dns_entry[0].hosted_zone_id
#     evaluate_target_health = false
#   }
# }

# ###############################################################
# # VIRGINIA SPOKE 01 - SSM PRIVATE HOSTED ZONE ASSOCIATION
# ###############################################################

# resource "aws_route53_zone_association" "virginia_spoke_01_ssm" {
#   provider = aws.virginia

#   zone_id = aws_route53_zone.virginia_hub_ssm.zone_id
#   vpc_id  = aws_vpc.virginia_spoke_01_vpc.id
# }

# ###############################################################
# # VIRGINIA SPOKE 01 - SSM MESSAGES PRIVATE HOSTED ZONE ASSOCIATION
# ###############################################################

# resource "aws_route53_zone_association" "virginia_spoke_01_ssmmessages" {
#   provider = aws.virginia

#   zone_id = aws_route53_zone.virginia_hub_ssm_messages.zone_id
#   vpc_id  = aws_vpc.virginia_spoke_01_vpc.id
# }

# ###############################################################
# # VIRGINIA SPOKE 01 - S3 PRIVATE HOSTED ZONE ASSOCIATION
# ###############################################################

# resource "aws_route53_zone_association" "virginia_spoke_01_s3" {
#   provider = aws.virginia

#   zone_id = aws_route53_zone.virginia_hub_s3.zone_id
#   vpc_id  = aws_vpc.virginia_spoke_01_vpc.id
# }

