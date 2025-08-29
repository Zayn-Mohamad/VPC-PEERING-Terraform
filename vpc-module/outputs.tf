output "vpc_aa_id" {
  description = "ID of the first VPC (vpc_aa)"
  value       = aws_vpc.vpc_aa.id
}

output "vpc_bb_id" {
  description = "ID of the second VPC (vpc_bb)"
  value       = aws_vpc.vpc_bb.id
}

output "vpc_aa_ipv6_cidr_block" {
  description = "IPv6 CIDR block assigned to vpc_aa"
  value       = aws_vpc.vpc_aa.ipv6_cidr_block
}

output "vpc_bb_ipv6_cidr_block" {
  description = "IPv6 CIDR block assigned to vpc_bb"
  value       = aws_vpc.vpc_bb.ipv6_cidr_block
}

output "vpc_peering_connection_id" {
  description = "ID of the VPC peering connection between vpc_aa and vpc_bb"
  value       = aws_vpc_peering_connection.vpcaa_vpcbb.id
}

output "vpcaa_route_table_id" {
  description = "Route table ID for vpc_aa"
  value       = aws_route_table.vpcaa_route_table.id
}

output "vpcbb_route_table_id" {
  description = "Route table ID for vpc_bb"
  value       = aws_route_table.vpcbb_route_table.id
}

output "vpc_aa_subnet_ids" {
  description = "List of subnet IDs in vpc_aa"
  value = [
    aws_subnet.private_sub_1_aa.id,
    aws_subnet.private_sub_2_aa.id
  ]
}

output "vpc_bb_subnet_ids" {
  description = "List of subnet IDs in vpc_bb"
  value = [
    aws_subnet.private_sub_1_bb.id,
    aws_subnet.private_sub_2_bb.id
  ]
}
