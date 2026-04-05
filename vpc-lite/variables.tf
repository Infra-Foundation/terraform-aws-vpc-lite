variable "name_prefix" {
  type        = string
  description = "Prefix for resource names."
}

variable "vpc_cidr" {
  type        = string
  description = "IPv4 CIDR for the VPC."
  default     = "10.0.0.0/16"
}

variable "availability_zone" {
  type        = string
  description = "Single AZ for both subnets. Leave empty to use the first available AZ in the region."
  default     = ""
}

variable "tags" {
  type        = map(string)
  description = "Optional tags merged into resources (no enforced tagging scheme)."
  default     = {}
}
