# vpc-lite

Single-AZ starter VPC: one public subnet, one private subnet, Internet Gateway, route tables, and one basic security group.

**Not included:** NAT Gateway, Flow Logs, NACLs, multi-AZ, production hardening. See the [Terraform AWS VPC Lite README](../README.md) for architecture, scope, limitations, and the [VPC Pro private upgrade](https://github.com/Infra-Foundation/terraform-aws-vpc-pro) (access after purchase).

## Usage

```hcl
module "vpc_lite" {
  source = "./vpc-lite"

  name_prefix = "myapp"
  vpc_cidr    = "10.0.0.0/16"
}
```

## Inputs

| Name | Description | Default |
|------|-------------|---------|
| `name_prefix` | Prefix for resource names | required |
| `vpc_cidr` | VPC IPv4 CIDR | `10.0.0.0/16` |
| `availability_zone` | Single AZ (empty = first AZ in region) | `""` |
| `tags` | Optional tags map | `{}` |

## Outputs

| Name | Description |
|------|-------------|
| `vpc_id` | VPC ID |
| `public_subnet_id` | Public subnet |
| `private_subnet_id` | Private subnet |
| `internet_gateway_id` | IGW |
| `public_route_table_id` | Public RT |
| `private_route_table_id` | Private RT |
| `basic_security_group_id` | Basic SG |

## Notes

- **Private subnet** has **no default route to the internet** (no NAT in this module). Add a NAT Gateway, VPC endpoints, or other paths in your own code if needed.
- Configure the AWS `provider` in the root module that calls this submodule.
