# #############################################################
# # VIRGINIA HUB SSM ENDPOINT SECURITY GROUP
# #############################################################

# resource "aws_security_group" "virginia_hub_ssm_sg" {
#   provider    = aws.virginia
#   name        = "${var.virginia_hub_prefix}-ssm-endpoint-sg"
#   description = "Virginia Hub SSM endpoint security group"
#   vpc_id      = aws_vpc.virginia_hub_vpc.id

#   tags = {
#     Name        = "${var.virginia_hub_prefix}-ssm-endpoint-sg"
#     environment = var.virginia_hub_environment
#   }
# }

# # INGRESS - VIRGINIA SPOKE 01

# resource "aws_vpc_security_group_ingress_rule" "virginia_hub_ssm_from_spoke_01" {
#   provider          = aws.virginia
#   security_group_id = aws_security_group.virginia_hub_ssm_sg.id
#   cidr_ipv4         = var.virginia_spoke_01_vpc_address_space
#   from_port         = 443
#   to_port           = 443
#   ip_protocol       = "tcp"
#   description       = "Allow HTTPS from Virginia Spoke 01"

#   tags = {
#     Name = "${var.virginia_hub_prefix}-https-from-spoke-01"
#   }
# }

# # INGRESS - VIRGINIA SPOKE 02

# resource "aws_vpc_security_group_ingress_rule" "virginia_hub_ssm_from_spoke_02" {
#   provider          = aws.virginia
#   security_group_id = aws_security_group.virginia_hub_ssm_sg.id
#   cidr_ipv4         = var.virginia_spoke_02_vpc_address_space
#   from_port         = 443
#   to_port           = 443
#   ip_protocol       = "tcp"
#   description       = "Allow HTTPS from Virginia Spoke 02"

#   tags = {
#     Name = "${var.virginia_hub_prefix}-https-from-spoke-02"
#   }
# }

# #############################################################
# # VIRGINIA HUB S3 ENDPOINT SECURITY GROUP
# #############################################################

# resource "aws_security_group" "virginia_hub_s3_sg" {
#   provider    = aws.virginia
#   name        = "${var.virginia_hub_prefix}-s3-endpoint-sg"
#   description = "Virginia Hub S3 endpoint security group"
#   vpc_id      = aws_vpc.virginia_hub_vpc.id

#   tags = {
#     Name        = "${var.virginia_hub_prefix}-s3-endpoint-sg"
#     environment = var.virginia_hub_environment
#   }
# }

# # INGRESS - VIRGINIA SPOKE 01

# resource "aws_vpc_security_group_ingress_rule" "virginia_hub_s3_from_spoke_01" {
#   provider          = aws.virginia
#   security_group_id = aws_security_group.virginia_hub_s3_sg.id
#   cidr_ipv4         = var.virginia_spoke_01_vpc_address_space
#   from_port         = 443
#   to_port           = 443
#   ip_protocol       = "tcp"
#   description       = "Allow HTTPS from Virginia Spoke 01"

#   tags = {
#     Name = "${var.virginia_hub_prefix}-s3-from-spoke-01"
#   }
# }

# # INGRESS - VIRGINIA SPOKE 02

# resource "aws_vpc_security_group_ingress_rule" "virginia_hub_s3_from_spoke_02" {
#   provider          = aws.virginia
#   security_group_id = aws_security_group.virginia_hub_s3_sg.id
#   cidr_ipv4         = var.virginia_spoke_02_vpc_address_space
#   from_port         = 443
#   to_port           = 443
#   ip_protocol       = "tcp"
#   description       = "Allow HTTPS from Virginia Spoke 02"

#   tags = {
#     Name = "${var.virginia_hub_prefix}-s3-from-spoke-02"
#   }
# }
# #############################################################
# # VIRGINIA SPOKE 01 SECURITY GROUP (OUTBOUND)
# #############################################################

# resource "aws_security_group" "virginia_spoke_01_sg" {
#   provider    = aws.virginia
#   name        = "${var.virginia_spoke_01_prefix}-sessionmanager-sg"
#   description = "Virginia Spoke 01 EC2 security group"
#   vpc_id      = aws_vpc.virginia_spoke_01_vpc.id

#   tags = {
#     Name        = "${var.virginia_spoke_01_prefix}-sg"
#     environment = var.virginia_spoke_01_environment
#   }
# }

# # EGRESS - HTTPS TO VIRGINIA HUB

# resource "aws_vpc_security_group_egress_rule" "virginia_spoke_01_https_to_hub" {
#   provider          = aws.virginia
#   security_group_id = aws_security_group.virginia_spoke_01_sg.id
#   cidr_ipv4         = var.virginia_hub_vpc_address_space
#   from_port         = 443
#   to_port           = 443
#   ip_protocol       = "tcp"
#   description       = "Allow HTTPS to Virginia Hub endpoints"

#   tags = {
#     Name = "${var.virginia_spoke_01_prefix}-https-to-hub"
#   }
# }

# #############################################################
# # VIRGINIA SPOKE 02 SECURITY GROUP (OUTBOUND)
# #############################################################

# resource "aws_security_group" "virginia_spoke_02_sg" {
#   provider    = aws.virginia
#   name        = "${var.virginia_spoke_02_prefix}-sessionmanager-sg"
#   description = "Virginia Spoke 02 EC2 security group"
#   vpc_id      = aws_vpc.virginia_spoke_02_vpc.id

#   tags = {
#     Name        = "${var.virginia_spoke_02_prefix}-sg"
#     environment = var.virginia_spoke_02_environment
#   }
# }

# # EGRESS - HTTPS TO VIRGINIA HUB

# resource "aws_vpc_security_group_egress_rule" "virginia_spoke_02_https_to_hub" {
#   provider          = aws.virginia
#   security_group_id = aws_security_group.virginia_spoke_02_sg.id
#   cidr_ipv4         = var.virginia_hub_vpc_address_space
#   from_port         = 443
#   to_port           = 443
#   ip_protocol       = "tcp"
#   description       = "Allow HTTPS to Virginia Hub endpoints"

#   tags = {
#     Name = "${var.virginia_spoke_02_prefix}-https-to-hub"
#   }
# }