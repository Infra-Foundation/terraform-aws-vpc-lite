variable "region" {
  type        = string
  description = "AWS region."
  default     = "us-east-1"
}

variable "name_prefix" {
  type        = string
  description = "Prefix for VPC resources."
  default     = "demo-lite"
}

variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR."
  default     = "10.0.0.0/16"
}

variable "availability_zone" {
  type        = string
  description = "Leave empty to use the first AZ in the region."
  default     = ""
}
