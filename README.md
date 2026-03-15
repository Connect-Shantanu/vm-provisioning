# 🚀 RHEL 9 High Availability Cluster Provisioning (GCP)

This project automates the deployment of a **2-node RHEL 9 Cluster** on Google Cloud Platform using **Terraform**. It is designed with high availability and enterprise security standards in mind.

## 🛠 Project Overview
As part of my infrastructure automation workflow, this repository provisions:
- **Compute:** 2x RHEL 9 (Pay-As-You-Go) VM Instances.
- **Networking:** Reserved Internal Static IPs (10.160.0.11 & 10.160.0.12) for cluster heartbeat and stability.
- **Scaling:** Optimized using Terraform `count` meta-arguments for consistent resource duplication.
- **Troubleshooting:** Serial Port Console enabled by default for kernel-level debugging.

## 📁 Repository Structure
```text
.
├── vm-provisioning/
│   ├── main.tf            # Core Infrastructure Logic
│   ├── variables.tf       # Input Parameter Definitions
│   ├── outputs.tf         # Post-deployment Resource Metadata
│   └── .terraform.lock.hcl # Provider Version Consistency
├── .gitignore             # Critical Secret Management (Excludes .tfvars & .tfstate)
└── README.md              # Project Documentation
