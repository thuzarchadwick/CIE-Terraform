#############################################################
# VIRGINIA HUB SSM MESSAGES ENDPOINT
#############################################################

resource "aws_vpc_endpoint" "virginia_hub_ssm_messages" {
  provider          = aws.virginia
  vpc_id            = aws_vpc.virginia_hub_vpc.id
  service_name      = "com.amazonaws.${var.virginia_hub_region}.ssmmessages"
  vpc_endpoint_type = "Interface"

  subnet_ids = [
    aws_subnet.virginia_hub_private_subnet01.id
  ]

  security_group_ids = [
    aws_security_group.virginia_hub_ssm_sg.id
  ]

  private_dns_enabled = false

  tags = {
    Name        = "${var.virginia_hub_prefix}-ssm-messages-endpoint"
    environment = var.virginia_hub_environment
  }
}

#############################################################
# VIRGINIA HUB SSM ENDPOINT
#############################################################

resource "aws_vpc_endpoint" "virginia_hub_ssm" {
  provider          = aws.virginia
  vpc_id            = aws_vpc.virginia_hub_vpc.id
  service_name      = "com.amazonaws.${var.virginia_hub_region}.ssm"
  vpc_endpoint_type = "Interface"

  subnet_ids = [
    aws_subnet.virginia_hub_private_subnet01.id
  ]

  security_group_ids = [
    aws_security_group.virginia_hub_ssm_sg.id
  ]

  private_dns_enabled = false

  tags = {
    Name        = "${var.virginia_hub_prefix}-ssm-endpoint"
    environment = var.virginia_hub_environment
  }
}

#############################################################
# VIRGINIA HUB S3 VPC ENDPOINT
#############################################################

resource "aws_vpc_endpoint" "virginia_hub_s3" {
  provider          = aws.virginia
  vpc_id            = aws_vpc.virginia_hub_vpc.id
  service_name      = "com.amazonaws.${var.virginia_hub_region}.s3"
  vpc_endpoint_type = "Interface"

  subnet_ids = [
    aws_subnet.virginia_hub_private_subnet01.id
  ]

  security_group_ids = [
    aws_security_group.virginia_hub_s3_sg.id
  ]

  private_dns_enabled = false

  tags = {
    Name        = "${var.virginia_hub_prefix}-s3-endpoint"
    environment = var.virginia_hub_environment
  }
}

#############################################################
# SHARED IAM ROLE FOR SESSION MANAGER FOR EC2
#############################################################

resource "aws_iam_role" "shared_session_manager_role" {
  provider = aws.virginia
  name     = "shared-session-manager-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = "sts:AssumeRole"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })
}

data "aws_iam_policy" "ssm_managed_instance_core" {
  provider = aws.virginia
  name     = "AmazonSSMManagedInstanceCore"
}

#############################################################
# S3 PERMISSION FOR CENTRALIZED SSM AGENT DOWNLOAD
#############################################################
#	Creates and attaches an inline policy directly to a role.
resource "aws_iam_role_policy" "shared_ssm_agent_s3_download" {
  provider = aws.virginia

  name = "shared-ssm-agent-s3-download"
  role = aws_iam_role.shared_session_manager_role.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "AllowDownloadS3Objects"
        Effect = "Allow"

        Action = [
          "s3:GetObject"
        ]

        Resource = [
          "arn:aws:s3:::thuzar-central-ssm-agent-us-east-1-2026/ssm/amazon-ssm-agent.deb",
          "arn:aws:s3:::thuzar-sg-storage-2026/tools/awscliv2.zip",
          "arn:aws:s3:::thuzar-sg-storage-2026/tools/aws/*"
        ]
      },
      {
        Sid    = "AllowListS3Bucket"
        Effect = "Allow"

        Action = [
          "s3:ListBucket"
        ]

        Resource = [
          "arn:aws:s3:::thuzar-sg-storage-2026"
        ]
      }
    ]
  })
}


resource "aws_iam_role_policy_attachment" "shared_ssm_policy" {
  provider   = aws.virginia
  role       = aws_iam_role.shared_session_manager_role.name
  policy_arn = data.aws_iam_policy.ssm_managed_instance_core.arn
}

resource "aws_iam_instance_profile" "shared_session_manager_profile" {
  provider = aws.virginia
  name     = "shared-session-manager-profile"
  role     = aws_iam_role.shared_session_manager_role.name
}