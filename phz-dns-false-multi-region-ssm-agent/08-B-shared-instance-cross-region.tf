
#############################################################
# VIRGINIA AMI
#############################################################

data "aws_ami" "virginia_shared_ami" {
  provider = aws.virginia

  owners = ["777459807044"]

  filter {
    name   = "image-id"
    values = ["ami-0e6bc56abdb059b01"]
  }
}

#############################################################
# OHIO AMI
#############################################################

data "aws_ami" "ohio_shared_ami" {
  provider = aws.ohio

  owners = ["777459807044"]

  filter {
    name   = "image-id"
    values = ["ami-053a128797503f63f"]
  }
}
#############################################################
# CANADA AMI
#############################################################

data "aws_ami" "canada_shared_ami" {
  provider = aws.canada

  owners = ["777459807044"]

  filter {
    name   = "image-id"
    values = ["ami-092fb5b61ea9ea1f2"]
  }
}

locals {
  # ==========================================
  # VIRGINIA SSM USER DATA
  # DO NOT CHANGE - ALREADY WORKING
  # ==========================================

  virginia_ssm_user_data = <<-EOF
    #!/bin/bash
    set -euxo pipefail

    exec > >(tee -a /var/log/ssm-agent-install.log) 2>&1

    SSM_AGENT_URL="https://s3.us-east-1.amazonaws.com/amazon-ssm-us-east-1/latest/debian_amd64/amazon-ssm-agent.deb"

    cd /tmp

    for i in {1..10}; do
      if command -v curl >/dev/null 2>&1 && \
         curl -fL --connect-timeout 15 -o amazon-ssm-agent.deb "$SSM_AGENT_URL"; then
        break
      fi

      echo "Download attempt $i failed. Retrying..."
      sleep 10
    done

    test -s amazon-ssm-agent.deb

    dpkg -i amazon-ssm-agent.deb

    systemctl enable amazon-ssm-agent
    systemctl restart amazon-ssm-agent

    systemctl status amazon-ssm-agent --no-pager
  EOF
}
# locals {
#   # ==========================================
#   # VIRGINIA SSM USER DATA
#   # DO NOT CHANGE - ALREADY WORKING
#   # ==========================================

#   virginia_ssm_user_data = <<-EOF
#     #!/bin/bash
#     set -euxo pipefail

#     exec > >(tee -a /var/log/ssm-agent-install.log) 2>&1

#     SSM_AGENT_URL="https://thuzar-central-ssm-agent-us-east-1-2026.s3.us-east-1.amazonaws.com/ssm/amazon-ssm-agent.deb"

#     cd /tmp

#     for i in {1..10}; do
#       if command -v curl >/dev/null 2>&1 && \
#          curl -fL --connect-timeout 15 -o amazon-ssm-agent.deb "$SSM_AGENT_URL"; then
#         break
#       fi

#       echo "Download attempt $i failed. Retrying..."
#       sleep 10
#     done

#     test -s amazon-ssm-agent.deb

#     dpkg -i amazon-ssm-agent.deb

#     systemctl enable amazon-ssm-agent
#     systemctl restart amazon-ssm-agent

#     systemctl status amazon-ssm-agent --no-pager

#   EOF

# }
#############################################################
# VIRGINIA SPOKE 01 EC2 INSTANCE
#############################################################

resource "aws_instance" "virginia_spoke_01_private_instance" {
  provider = aws.virginia

  ami           = data.aws_ami.virginia_shared_ami.id
  instance_type = var.aws_instance_type

  subnet_id = aws_subnet.virginia_spoke_01_private_subnet01.id

  iam_instance_profile = aws_iam_instance_profile.shared_session_manager_profile.name

  vpc_security_group_ids = [
    aws_security_group.virginia_spoke_01_sg.id
  ]

  depends_on = [
    aws_iam_role_policy_attachment.shared_ssm_policy,

    aws_route.virginia_spoke_01_to_hub,
    aws_route.virginia_hub_to_spoke_01,

    aws_route53_zone_association.virginia_spoke_01,

    aws_route53_record.virginia_hub_s3_record,
    aws_route53_record.virginia_hub_ssm_record,
    aws_route53_record.virginia_hub_ssmmessages_record
  ]

  user_data_replace_on_change = true
  user_data                   = local.virginia_ssm_user_data

  tags = {
    Name        = "${var.virginia_spoke_01_prefix}-private-instance01"
    Environment = var.virginia_spoke_01_environment
    Service     = "virginia_spoke_01"
  }
}

#############################################################
# VIRGINIA SPOKE 02 EC2 INSTANCE
#############################################################

resource "aws_instance" "virginia_spoke_02_private_instance" {
  provider = aws.virginia

  ami           = data.aws_ami.virginia_shared_ami.id
  instance_type = var.aws_instance_type

  subnet_id = aws_subnet.virginia_spoke_02_private_subnet01.id

  iam_instance_profile = aws_iam_instance_profile.shared_session_manager_profile.name

  vpc_security_group_ids = [
    aws_security_group.virginia_spoke_02_sg.id
  ]

  depends_on = [
    aws_iam_role_policy_attachment.shared_ssm_policy,

    aws_route.virginia_spoke_02_to_hub,
    aws_route.virginia_hub_to_spoke_02,

    aws_route53_zone_association.virginia_spoke_02,

    aws_route53_record.virginia_hub_s3_record,
    aws_route53_record.virginia_hub_ssm_record,
    aws_route53_record.virginia_hub_ssmmessages_record
  ]

  user_data_replace_on_change = true
  user_data                   = local.virginia_ssm_user_data

  tags = {
    Name        = "${var.virginia_spoke_02_prefix}-private-instance01"
    Environment = var.virginia_spoke_02_environment
    Service     = "virginia_spoke_02"
  }
}
#############################################################
# OHIO SPOKE 01 EC2 INSTANCE
#############################################################

resource "aws_instance" "ohio_spoke_01_private_instance" {
  provider = aws.ohio

  ami           = data.aws_ami.ohio_shared_ami.id
  instance_type = var.aws_instance_type

  subnet_id = aws_subnet.ohio_spoke_01_private_subnet01.id

  iam_instance_profile = aws_iam_instance_profile.shared_session_manager_profile.name

  vpc_security_group_ids = [
    aws_security_group.ohio_spoke_01_sg.id
  ]

  depends_on = [
    # IAM
    aws_iam_role_policy_attachment.shared_ssm_policy,

    # Local Ohio VPC peering routes
    aws_route.ohio_spoke_01_to_hub,
    aws_route.ohio_hub_to_spoke_01,

    # Cross-region peering routes to Virginia
    aws_route.ohio_spoke_01_to_virginia_hub,
    aws_route.virginia_hub_to_ohio_spoke_01,

    # Route 53
    aws_route53_zone_association.ohio_spoke_01,
    aws_route53_record.ohio_hub_ssm_record,
    aws_route53_record.ohio_hub_ssmmessages_record,
    aws_route53_record.virginia_hub_s3_record,

    # Security group rules
    aws_vpc_security_group_ingress_rule.ohio_hub_ssm_from_spoke_01,
    aws_vpc_security_group_ingress_rule.virginia_hub_s3_from_ohio_spoke_01,

    aws_vpc_security_group_egress_rule.ohio_spoke_01_https_to_hub,
    aws_vpc_security_group_egress_rule.ohio_spoke_01_https_to_virginia_s3,

    # Virginia S3 endpoint
    aws_vpc_endpoint.virginia_hub_s3
  ]

  user_data_replace_on_change = true
  user_data                   = local.virginia_ssm_user_data

  tags = {
    Name        = "${var.ohio_spoke_01_prefix}-private-instance01"
    Environment = var.ohio_spoke_01_environment
    Service     = "ohio_spoke_01"
  }
}
#############################################################
# OHIO SPOKE 02 EC2 INSTANCE
#############################################################

resource "aws_instance" "ohio_spoke_02_private_instance" {
  provider = aws.ohio

  ami           = data.aws_ami.ohio_shared_ami.id
  instance_type = var.aws_instance_type

  subnet_id = aws_subnet.ohio_spoke_02_private_subnet01.id

  iam_instance_profile = aws_iam_instance_profile.shared_session_manager_profile.name

  vpc_security_group_ids = [
    aws_security_group.ohio_spoke_02_sg.id
  ]

  depends_on = [
    # IAM
    aws_iam_role_policy_attachment.shared_ssm_policy,

    # Local Ohio VPC peering routes
    aws_route.ohio_spoke_02_to_hub,
    aws_route.ohio_hub_to_spoke_02,

    # Cross-region peering routes to Virginia
    aws_route.ohio_spoke_02_to_virginia_hub,
    aws_route.virginia_hub_to_ohio_spoke_02,

    # Route 53
    aws_route53_zone_association.ohio_spoke_02,
    aws_route53_record.ohio_hub_ssm_record,
    aws_route53_record.ohio_hub_ssmmessages_record,
    aws_route53_record.virginia_hub_s3_record,

    # Security group rules
    aws_vpc_security_group_ingress_rule.ohio_hub_ssm_from_spoke_02,
    aws_vpc_security_group_ingress_rule.virginia_hub_s3_from_ohio_spoke_02,

    aws_vpc_security_group_egress_rule.ohio_spoke_02_https_to_hub,
    aws_vpc_security_group_egress_rule.ohio_spoke_02_https_to_virginia_s3,

    # Virginia S3 endpoint
  aws_vpc_endpoint.virginia_hub_s3]




  user_data_replace_on_change = true
  user_data                   = local.virginia_ssm_user_data

  tags = {
    Name        = "${var.ohio_spoke_02_prefix}-private-instance01"
    Environment = var.ohio_spoke_02_environment
    Service     = "ohio_spoke_02"
  }
}

#############################################################
# CANADA SPOKE 01 EC2 INSTANCE
#############################################################

resource "aws_instance" "canada_spoke_01_private_instance" {
  provider = aws.canada

  ami           = data.aws_ami.canada_shared_ami.id
  instance_type = var.aws_instance_type

  subnet_id = aws_subnet.canada_spoke_01_private_subnet01.id

  iam_instance_profile = aws_iam_instance_profile.shared_session_manager_profile.name

  vpc_security_group_ids = [
    aws_security_group.canada_spoke_01_sg.id
  ]

  # depends_on = [
  #   # IAM
  #   aws_iam_role_policy_attachment.shared_ssm_policy,

  #   # Local Canada VPC peering routes
  #   aws_route.canada_spoke_01_to_hub,
  #   aws_route.canada_hub_to_spoke_01,

  #   # Cross-region peering routes to Virginia
  #   aws_route.canada_spoke_01_to_virginia_hub,
  #   aws_route.virginia_hub_to_canada_spoke_01,

  #   # Route 53
  #   aws_route53_zone_association.canada_spoke_01,
  #   aws_route53_record.canada_hub_ssm_record,
  #   aws_route53_record.canada_hub_ssmmessages_record,
  #   aws_route53_record.virginia_hub_s3_record,

  #   # Security group rules
  #   aws_vpc_security_group_ingress_rule.canada_hub_ssm_from_spoke_01,
  #   aws_vpc_security_group_ingress_rule.virginia_hub_s3_from_canada_spoke_01,

  #   aws_vpc_security_group_egress_rule.canada_spoke_01_https_to_hub,
  #   aws_vpc_security_group_egress_rule.canada_spoke_01_https_to_virginia_s3,

  #   # Virginia S3 endpoint
  #   aws_vpc_endpoint.virginia_hub_s3
  # ]
  user_data_replace_on_change = true
  user_data                   = local.virginia_ssm_user_data

  tags = {
    Name        = "${var.canada_spoke_01_prefix}-private-instance01"
    Environment = var.canada_spoke_01_environment
    Service     = "canada_spoke_01"
  }
}

#############################################################
# CANADA SPOKE 02 EC2 INSTANCE
#############################################################

resource "aws_instance" "canada_spoke_02_private_instance" {
  provider = aws.canada

  ami           = data.aws_ami.canada_shared_ami.id
  instance_type = var.aws_instance_type

  subnet_id = aws_subnet.canada_spoke_02_private_subnet01.id

  iam_instance_profile = aws_iam_instance_profile.shared_session_manager_profile.name

  vpc_security_group_ids = [
    aws_security_group.canada_spoke_02_sg.id
  ]

  # depends_on = [
  #   # IAM
  #   aws_iam_role_policy_attachment.shared_ssm_policy,

  #   # Local Canada VPC peering routes
  #   aws_route.canada_spoke_02_to_hub,
  #   aws_route.canada_hub_to_spoke_02,

  #   # Cross-region peering routes to Virginia
  #   aws_route.canada_spoke_02_to_virginia_hub,
  #   aws_route.virginia_hub_to_canada_spoke_02,

  #   # Route 53
  #   aws_route53_zone_association.canada_spoke_02,
  #   aws_route53_record.canada_hub_ssm_record,
  #   aws_route53_record.canada_hub_ssmmessages_record,
  #   aws_route53_record.virginia_hub_s3_record,

  #   # Security group rules
  #   aws_vpc_security_group_ingress_rule.canada_hub_ssm_from_spoke_02,
  #   aws_vpc_security_group_ingress_rule.virginia_hub_s3_from_canada_spoke_02,

  #   aws_vpc_security_group_egress_rule.canada_spoke_02_https_to_hub,
  #   aws_vpc_security_group_egress_rule.canada_spoke_02_https_to_virginia_s3,

  #   # Virginia S3 endpoint
  #   aws_vpc_endpoint.virginia_hub_s3
  # ]

  user_data_replace_on_change = true
  user_data                   = local.virginia_ssm_user_data

  tags = {
    Name        = "${var.canada_spoke_02_prefix}-private-instance01"
    Environment = var.canada_spoke_02_environment
    Service     = "canada_spoke_02"
  }
}