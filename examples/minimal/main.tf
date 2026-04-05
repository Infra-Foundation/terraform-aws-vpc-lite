provider "aws" {
  region = var.region
}

module "vpc_lite" {
  source = "../../vpc-lite"

  name_prefix       = var.name_prefix
  vpc_cidr          = var.vpc_cidr
  availability_zone = var.availability_zone
}
