# Terraform AWS Foundation (Free Version) — VPC Starter Module

**Search:** `terraform aws vpc module` · `terraform vpc example` · `terraform aws foundation` · `terraform aws infrastructure` · `terraform modules`

A **free, limited starter** for learning and small experiments on AWS. This repo ships **`vpc-lite`**: a **single-AZ** VPC with **one public subnet**, **one private subnet**, an **Internet Gateway**, basic **route tables**, and **one security group**—intentionally **without** NAT, Flow Logs, NACLs, multi-AZ, or production-grade opinionation.

For **terraform vpc best practices**, **terraform vpc multi az**, NAT, observability, and reusable bundles, see **What’s NOT included** below and the **upgrade** path.

---

## Overview

**Terraform AWS Foundation** (this public repo) is the **free tier** of a broader **AWS Terraform** library. The **`vpc-lite`** module is a **terraform vpc example** you can copy or reference to get a minimal network footprint in one region and one availability zone.

It is **not** production-ready: there is **no NAT Gateway**, so **private subnets do not have a default route to the internet**. That matches a common learning setup and keeps hourly cost low. Add NAT, endpoints, or a premium module when you move to real workloads.

---

## Architecture diagram (lite version)

Single region, **single AZ**, **one public** + **one private** subnet, **Internet Gateway** only (no NAT).

```mermaid
flowchart TB
  subgraph Internet
    U[Users / Internet]
  end

  subgraph VPC["VPC (single AZ)"]
    IGW[Internet Gateway]
    PUB[Public subnet]
    PRIV[Private subnet]
    RTpub[Public route table]
    RTpriv[Private route table]
    SG[Basic security group]
  end

  U --> IGW
  IGW --> PUB
  RTpub --> IGW
  PRIV --> RTpriv
```

Private subnet traffic does not use a NAT in this free module; add your own NAT or use the **premium** stack for **multi-AZ** and **NAT**.

---

## Features (free version)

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

## What’s NOT included (premium version)

This is the **paid / full** product line—**multi-AZ**, **NAT gateways**, **VPC Flow Logs**, **NACLs**, **ALB**-ready security groups, **bundle** integrations, **advanced tagging**, **input validations**, **complete examples**, **production-ready** defaults, and **architecture assets**.

| Missing in free | Why upgrade |
|-----------------|---------------|
| **Multi-AZ** | HA and fault isolation across AZs |
| **NAT gateways** | Private subnet egress to internet |
| **Flow logs** | Audit and forensics |
| **NACLs** | Extra network layer |
| **ALB module** | Production load balancing |
| **Bundle module** | Composed stacks |
| **Advanced tagging** | Project / Environment / governance |
| **Validations** | Safer inputs |
| **Complete examples** | End-to-end patterns |
| **Production-ready architecture** | Hardening and operations |

**Upgrade to the premium version** for full **production-ready** **terraform aws infrastructure**: secure-by-default patterns, modular reuse, and **enterprise-grade** structure.

---

## Upgrade link

Replace with your real checkout when ready:

- **Gumroad:** `https://YOURSTORE.gumroad.com/l/terraform-aws-foundation-premium`
- **Lemon Squeezy:** `https://YOURSTORE.lemonsqueezy.com/`
- **Payhip:** `https://payhip.com/YOURPRODUCT`
- **Website:** `https://yourdomain.com/terraform-aws-foundation`

---

## Why upgrade?

- **Save hours of engineering time** wiring NAT, logs, HA, and security.
- **Production-ready** layouts aligned with **terraform vpc best practices**.
- **Secure by default** options in the full module (defense in depth).
- **Modular** and **reusable** across teams and environments.
- **Enterprise-grade** structure for audits and scale.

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

**Community:** open issues on this repo for the **free** module.

**Paid:** **support**, **customization**, and **consulting** for the premium stack—contact via your **upgrade** page or email once listed.

---

## License

[MIT](./LICENSE)

---

## SEO / keywords used on this page

terraform aws vpc module, terraform vpc example, terraform vpc multi az, terraform vpc best practices, terraform aws infrastructure, terraform aws foundation, terraform modules for sale (see Upgrade link).
