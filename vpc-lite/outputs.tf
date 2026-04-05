output "vpc_id" {
  description = "VPC ID."
  value       = aws_vpc.this.id
}

output "vpc_cidr" {
  description = "VPC CIDR block."
  value       = aws_vpc.this.cidr_block
}

output "availability_zone" {
  description = "AZ used for public and private subnets."
  value       = local.az
}

output "public_subnet_id" {
  description = "Public subnet ID."
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "Private subnet ID."
  value       = aws_subnet.private.id
}

output "internet_gateway_id" {
  description = "Internet Gateway ID."
  value       = aws_internet_gateway.this.id
}

output "public_route_table_id" {
  description = "Public route table ID (default route to IGW)."
  value       = aws_route_table.public.id
}

output "private_route_table_id" {
  description = "Private route table ID (no internet route; add NAT or endpoints separately)."
  value       = aws_route_table.private.id
}

output "basic_security_group_id" {
  description = "ID of the basic security group."
  value       = aws_security_group.basic.id
}
