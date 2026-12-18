#############################################################
# CANADA SPOKE 01 TO HUB VPC PEERING
#############################################################

resource "aws_vpc_peering_connection" "canada_spoke_01_peering_hub" {
  provider = aws.canada

  vpc_id      = aws_vpc.canada_spoke_01_vpc.id
  peer_vpc_id = aws_vpc.canada_hub_vpc.id
  auto_accept = true

  requester {
    allow_remote_vpc_dns_resolution = true
  }

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  tags = {
    Name = "canada-spoke-01-to-hub"
  }
}

#############################################################
# CANADA SPOKE 02 TO HUB VPC PEERING
#############################################################

resource "aws_vpc_peering_connection" "canada_spoke_02_peering_hub" {
  provider = aws.canada

  vpc_id      = aws_vpc.canada_spoke_02_vpc.id
  peer_vpc_id = aws_vpc.canada_hub_vpc.id
  auto_accept = true

  requester {
    allow_remote_vpc_dns_resolution = true
  }

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  tags = {
    Name = "canada-spoke-02-to-hub"
  }
}

#############################################################
# CANADA SPOKE 01 ROUTE TO HUB
#############################################################

resource "aws_route" "canada_spoke_01_to_hub" {
  provider = aws.canada

  route_table_id            = aws_route_table.canada_spoke_01_private_rtb01.id
  destination_cidr_block    = var.canada_hub_vpc_address_space
  vpc_peering_connection_id = aws_vpc_peering_connection.canada_spoke_01_peering_hub.id
}

#############################################################
# CANADA HUB ROUTE TO SPOKE 01
#############################################################

resource "aws_route" "canada_hub_to_spoke_01" {
  provider = aws.canada

  route_table_id            = aws_route_table.canada_hub_private_rtb01.id
  destination_cidr_block    = var.canada_spoke_01_vpc_address_space
  vpc_peering_connection_id = aws_vpc_peering_connection.canada_spoke_01_peering_hub.id
}

#############################################################
# CANADA SPOKE 02 ROUTE TO HUB
#############################################################

resource "aws_route" "canada_spoke_02_to_hub" {
  provider = aws.canada

  route_table_id            = aws_route_table.canada_spoke_02_private_rtb01.id
  destination_cidr_block    = var.canada_hub_vpc_address_space
  vpc_peering_connection_id = aws_vpc_peering_connection.canada_spoke_02_peering_hub.id
}

#############################################################
# CANADA HUB ROUTE TO SPOKE 02
#############################################################

resource "aws_route" "canada_hub_to_spoke_02" {
  provider = aws.canada

  route_table_id            = aws_route_table.canada_hub_private_rtb01.id
  destination_cidr_block    = var.canada_spoke_02_vpc_address_space
  vpc_peering_connection_id = aws_vpc_peering_connection.canada_spoke_02_peering_hub.id
}

#############################################################
# Canada Spoke 01 to Virginia Hub VPC Peering (CROSS REGION)
#############################################################

resource "aws_vpc_peering_connection" "canada_spoke_01_peering_virginia_hub" {
  provider = aws.canada

  vpc_id      = aws_vpc.canada_spoke_01_vpc.id
  peer_vpc_id = aws_vpc.virginia_hub_vpc.id
  peer_region = var.virginia_hub_region

  auto_accept = false

  # requester {
  #   allow_remote_vpc_dns_resolution = true
  # }

  tags = {
    Name = "canada-spoke-01-to-virginia-hub"
  }
}

#############################################################
# ACCEPT CANADA SPOKE 01 TO VIRGINIA HUB PEERING
#############################################################

resource "aws_vpc_peering_connection_accepter" "canada_spoke_01_peering_virginia_hub" {
  provider = aws.virginia

  vpc_peering_connection_id = aws_vpc_peering_connection.canada_spoke_01_peering_virginia_hub.id

  auto_accept = true

  # accepter {
  #   allow_remote_vpc_dns_resolution = true
  # }
}

# Spoke 01 to Hub route (Canada route table association)
resource "aws_route" "canada_spoke_01_to_virginia_hub" {
  provider = aws.canada

  route_table_id = aws_route_table.canada_spoke_01_private_rtb01.id

  destination_cidr_block = var.virginia_hub_vpc_address_space

  vpc_peering_connection_id = aws_vpc_peering_connection.canada_spoke_01_peering_virginia_hub.id

  depends_on = [
    aws_vpc_peering_connection_accepter.canada_spoke_01_peering_virginia_hub
  ]
}

# Virginia Hub to Canada Spoke 01 route
resource "aws_route" "virginia_hub_to_canada_spoke_01" {
  provider = aws.virginia

  route_table_id = aws_route_table.virginia_hub_private_rtb01.id

  destination_cidr_block = var.canada_spoke_01_vpc_address_space

  vpc_peering_connection_id = aws_vpc_peering_connection.canada_spoke_01_peering_virginia_hub.id

  depends_on = [
    aws_vpc_peering_connection_accepter.canada_spoke_02_peering_virginia_hub
  ]
}


#############################################################
# Canada Spoke 02 to Virginia Hub VPC Peering (CROSS REGION)
#############################################################

resource "aws_vpc_peering_connection" "canada_spoke_02_peering_virginia_hub" {
  provider = aws.canada

  vpc_id      = aws_vpc.canada_spoke_02_vpc.id
  peer_vpc_id = aws_vpc.virginia_hub_vpc.id
  peer_region = var.virginia_hub_region

  auto_accept = false

  # requester {
  #   allow_remote_vpc_dns_resolution = true
  # }

  tags = {
    Name = "canada-spoke-02-to-virginia-hub"
  }
}

#############################################################
# ACCEPT CANADA SPOKE 02 TO VIRGINIA HUB PEERING
#############################################################

resource "aws_vpc_peering_connection_accepter" "canada_spoke_02_peering_virginia_hub" {
  provider = aws.virginia

  vpc_peering_connection_id = aws_vpc_peering_connection.canada_spoke_02_peering_virginia_hub.id

  auto_accept = true

  # accepter {
  #   allow_remote_vpc_dns_resolution = true
  # }
}

# Spoke 02 to Hub route (Canada route table association)
resource "aws_route" "canada_spoke_02_to_virginia_hub" {
  provider = aws.canada

  route_table_id = aws_route_table.canada_spoke_02_private_rtb01.id

  destination_cidr_block = var.virginia_hub_vpc_address_space

  vpc_peering_connection_id = aws_vpc_peering_connection.canada_spoke_02_peering_virginia_hub.id
}

# Virginia Hub to Canada Spoke 02 route
resource "aws_route" "virginia_hub_to_canada_spoke_02" {
  provider = aws.virginia

  route_table_id = aws_route_table.virginia_hub_private_rtb01.id

  destination_cidr_block = var.canada_spoke_02_vpc_address_space

  vpc_peering_connection_id = aws_vpc_peering_connection.canada_spoke_02_peering_virginia_hub.id
}