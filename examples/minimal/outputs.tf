output "vpc_id" {
  value = module.vpc_lite.vpc_id
}

output "public_subnet_id" {
  value = module.vpc_lite.public_subnet_id
}

output "private_subnet_id" {
  value = module.vpc_lite.private_subnet_id
}

output "basic_security_group_id" {
  value = module.vpc_lite.basic_security_group_id
}
