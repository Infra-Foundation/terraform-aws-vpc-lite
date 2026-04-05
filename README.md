# Terraform AWS VPC Lite (Free Version) — VPC Starter Module

**Search:** `terraform aws vpc module` · `terraform vpc example` · `terraform aws vpc lite` · `terraform aws infrastructure` · `terraform modules`

A **free, limited starter** for learning and small experiments on AWS. This repo ships **`vpc-lite`**: a **single-AZ** VPC with **one public subnet**, **one private subnet**, an **Internet Gateway**, basic **route tables**, and **one security group**—intentionally **without** NAT, Flow Logs, NACLs, multi-AZ, or production-grade opinionation.

For patterns such as **multi-AZ**, **NAT**, Flow Logs, and stricter network controls, extend this module in your own Terraform, or use **[VPC Pro](#vpc-pro-private-upgrade)** in the private repo if you have access. See **Limitations** below.

---

## Overview

**Terraform AWS VPC Lite** (this public repo) is a **free, minimal** networking starter for AWS. The **`vpc-lite`** module is a **terraform vpc example** you can copy or reference to get a small footprint in one region and one availability zone.

It is **not** production-ready: there is **no NAT Gateway**, so **private subnets do not have a default route to the internet**. That matches a common learning setup and keeps hourly cost low. For real workloads, add NAT Gateways, VPC endpoints, or other routes in your own configuration.

---

## Architecture diagram (lite version)

Single region, **one AZ**, **one public** and **one private** subnet inside one **VPC**. The **Internet Gateway** is attached to the VPC; only the **public route table** sends `0.0.0.0/0` to the IGW. The **private route table** has **no** default route to the internet (no NAT in this module). **Subnet ↔ route table** links are **associations** in AWS. The **basic security group** is a VPC-level resource you attach to instance ENIs in either subnet.

```mermaid
flowchart TB
  Internet[("Internet")]

  subgraph VPC["VPC — single AZ"]
    IGW["Internet Gateway<br/>(attached to VPC)"]

    PUB["Public subnet"]
    RTpub["Public route table<br/>0.0.0.0/0 → IGW"]

    PRIV["Private subnet"]
    RTpriv["Private route table<br/>local VPC routes only<br/>no path to IGW"]

    SG["Basic security group<br/>(VPC-scoped)"]
  end

  Internet <-->|public subnet workloads| IGW
  RTpub -->|default route target| IGW
  PUB -->|0.0.0.0/0 traffic path| IGW
  RTpub -.->|subnet association| PUB
  RTpriv -.->|subnet association| PRIV
  SG -.->|assign to ENIs in| PUB
  SG -.->|assign to ENIs in| PRIV
```

Private subnet instances have **no** routed path to the internet unless you add NAT, endpoints, or other resources yourself.

---

## Features

| Included | Notes |
|----------|--------|
| 1 VPC | Configurable CIDR (default `10.0.0.0/16`) |
| 1 public subnet | Internet access via IGW |
| 1 private subnet | Same AZ; **no internet egress** without NAT or endpoints |
| Single AZ | Optional explicit AZ or first AZ in region |
| Internet Gateway | Public default route `0.0.0.0/0` |
| Route tables | Public (to IGW) + private (local / no NAT route) |
| Basic security group | VPC-wide ingress + egress rules (see module README) |

---

## What’s included

| Item | Path |
|------|------|
| **vpc-lite** module | [`vpc-lite/`](./vpc-lite/) |
| **Minimal example** | [`examples/minimal/`](./examples/minimal/) |
| **Module docs** | [`vpc-lite/README.md`](./vpc-lite/README.md) |

---

## Limitations (not included in `vpc-lite`)

This module stays intentionally small. Typical additions for production or richer labs are **your** responsibility outside this repo:

| Not included | Typical approach |
|--------------|------------------|
| **Multi-AZ** | Add subnets and route tables per AZ in your root module |
| **NAT Gateway** | Add `aws_nat_gateway`, private route `0.0.0.0/0` → NAT, and public subnet for NAT |
| **VPC Flow Logs** | Add `aws_flow_log` to CloudWatch or S3 |
| **NACLs** | Add `aws_network_acl` resources if you need layer-4 subnet ACLs |
| **ALB / NLB** | Add load balancer modules or resources in public or private subnets as needed |
| **VPC endpoints** | Add interface or gateway endpoints for AWS APIs without internet egress |
| **Stronger tagging / validation** | Extend variables with `validation` blocks and your tag policy |
| **Hardened security groups** | Replace or wrap the basic SG with least-privilege rules |

---

## VPC Pro (private upgrade)

**[terraform-aws-vpc-pro](https://github.com/Infra-Foundation/terraform-aws-vpc-pro)** is the **private** Infra Foundation module that builds on the same idea as VPC Lite: a full **VPC** story with **multi-AZ**, **NAT gateways**, **VPC Flow Logs**, and other production-oriented defaults and documentation. Use it when you want a maintained upgrade path instead of extending **vpc-lite** yourself.

- The repository is **private** on GitHub. You get access after **purchase** or **org onboarding** (invite to `Infra-Foundation/terraform-aws-vpc-pro`).
- Point your root module `source` at that repo (tag or ref your team standardizes on), the same way you would any private Terraform module.
- Keep **VPC Pro** source and licensed artifacts **out of this public repo** and out of public forks of **terraform-aws-vpc-lite**.

If you need access, use your **Infra Foundation** order or account flow (for example the product catalog / checkout you were given when buying modules).

---

## Quick start (minimal example)

```bash
cd examples/minimal
cp terraform.tfvars.example terraform.tfvars   # optional
terraform init
terraform apply
```

Requires AWS credentials and permission to create VPC networking resources.

---

## Support

Open issues on this repository for questions or bugs related to **Terraform AWS VPC Lite**.

---

## License

[MIT](./LICENSE)

---

## SEO / keywords used on this page

terraform aws vpc module, terraform vpc example, terraform vpc multi az, terraform vpc best practices, terraform aws infrastructure, terraform aws vpc lite, terraform modules.
