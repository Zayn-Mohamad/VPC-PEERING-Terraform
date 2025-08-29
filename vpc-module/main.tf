resource "aws_vpc" "vpc_aa" {
  cidr_block                       = var.first_vpc_cidr
  instance_tenancy                 = "default"
  assign_generated_ipv6_cidr_block = true
  enable_dns_hostnames             = true
  enable_dns_support               = true
  tags = {
    Name = "my-first-vpc"
  }
}

resource "aws_subnet" "private_sub_1_aa" {
  vpc_id                          = aws_vpc.vpc_aa.id
  cidr_block                      = var.first_subnet_aa
  map_public_ip_on_launch         = false
  availability_zone               = "us-east-1a"
  assign_ipv6_address_on_creation = true
  ipv6_cidr_block                 = cidrsubnet(aws_vpc.vpc_aa.ipv6_cidr_block, 8, 0)
  tags = {
    Name = "private-subnet-1-aa"
  }
}

resource "aws_subnet" "private_sub_2_aa" {
  vpc_id                          = aws_vpc.vpc_aa.id
  cidr_block                      = var.second_subnet_aa
  map_public_ip_on_launch         = false
  availability_zone               = "us-east-1b"
  assign_ipv6_address_on_creation = true
  ipv6_cidr_block                 = cidrsubnet(aws_vpc.vpc_aa.ipv6_cidr_block, 8, 1)
  tags = {
    Name = "private-subnet-2-aa"
  }
}

##

resource "aws_vpc" "vpc_bb" {
  cidr_block                       = var.second_vpc_cidr
  instance_tenancy                 = "default"
  assign_generated_ipv6_cidr_block = true
  enable_dns_hostnames             = true
  enable_dns_support               = true
  tags = {
    Name = "my-second-vpc"
  }
}

resource "aws_subnet" "private_sub_1_bb" {
  vpc_id                          = aws_vpc.vpc_bb.id
  cidr_block                      = var.first_subnet_bb
  map_public_ip_on_launch         = false
  availability_zone               = "us-east-1a"
  assign_ipv6_address_on_creation = true
  ipv6_cidr_block                 = cidrsubnet(aws_vpc.vpc_bb.ipv6_cidr_block, 8, 0)
  tags = {
    Name = "private-subnet-1-bb"
  }
}

resource "aws_subnet" "private_sub_2_bb" {
  vpc_id                          = aws_vpc.vpc_bb.id
  cidr_block                      = var.second_subnet_bb
  map_public_ip_on_launch         = false
  availability_zone               = "us-east-1b"
  assign_ipv6_address_on_creation = true
  ipv6_cidr_block                 = cidrsubnet(aws_vpc.vpc_bb.ipv6_cidr_block, 8, 1)
  tags = {
    Name = "private-subnet-2-bb"
  }
}

## now let's create the peering connection. 

resource "aws_vpc_peering_connection" "vpcaa_vpcbb" {
  #peer_owner_id only needed for cross accounts connections 
  peer_vpc_id = aws_vpc.vpc_bb.id
  vpc_id      = aws_vpc.vpc_aa.id
  auto_accept = true
  accepter {
    allow_remote_vpc_dns_resolution = true
  }
  requester {
    allow_remote_vpc_dns_resolution = true
  }
}

## now we add routing tables rules : 

output "peering_connection_ID" {
  value = aws_vpc_peering_connection.vpcaa_vpcbb.id
}

resource "aws_route_table" "vpcaa_route_table" {
  vpc_id = aws_vpc.vpc_aa.id
  tags = {
    Name = "vpcaa-custom-RT"
  }
}


locals {
  aa_subnets = {
    "private_sub_1_aa" = aws_subnet.private_sub_1_aa.id
    "private_sub_2_aa" = aws_subnet.private_sub_2_aa.id
  }
}

resource "aws_route_table_association" "aa_assoc" {
  for_each       = local.aa_subnets
  subnet_id      = each.value
  route_table_id = aws_route_table.vpcaa_route_table.id
}

resource "aws_route" "vpcaa_to_vpcbb_ipv4" {
  route_table_id            = aws_route_table.vpcaa_route_table.id
  destination_cidr_block    = var.second_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.vpcaa_vpcbb.id
}

resource "aws_route" "vpcaa_to_vpcbb_ipv6" {
  route_table_id            = aws_route_table.vpcaa_route_table.id
  destination_cidr_block    = aws_vpc.vpc_bb.ipv6_cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.vpcaa_vpcbb.id
}

resource "aws_route_table" "vpcbb_route_table" {
  vpc_id = aws_vpc.vpc_bb.id
  tags = {
    Name = "vpcbb-custom-RT"
  }
}

locals {
  bb_subnets = {
    "private_sub_1_bb" = aws_subnet.private_sub_1_bb.id
    "private_sub_2_bb" = aws_subnet.private_sub_2_bb.id
  }
}

resource "aws_route_table_association" "bb_assoc" {
  for_each       = local.bb_subnets
  subnet_id      = each.value
  route_table_id = aws_route_table.vpcbb_route_table.id
}

resource "aws_route" "vpcbb_to_vpcaa_ipv4" {
  route_table_id            = aws_route_table.vpcbb_route_table.id
  destination_cidr_block    = var.first_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.vpcaa_vpcbb.id
}

resource "aws_route" "vpcbb_to_vpcaa_ipv6" {
  route_table_id            = aws_route_table.vpcbb_route_table.id
  destination_cidr_block    = aws_vpc.vpc_aa.ipv6_cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.vpcaa_vpcbb.id
}


