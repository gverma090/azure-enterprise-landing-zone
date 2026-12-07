# Azure Enterprise-Scale Landing Zone (Terraform)

[![Terraform](https://img.shields.io/badge/Terraform-1.9+-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Azure](https://img.shields.io/badge/Microsoft_Azure-Landing_Zone-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://azure.microsoft.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

Modular Terraform Infrastructure-as-Code (IaC) implementing an **Azure Enterprise-Scale Landing Zone** with strict Management Group hierarchy, Subscription isolation, Resource Group segmentation, and Management-Level Policy enforcement.

## Architecture Overview

```mermaid
graph TD
    Root["Management Group [Root]"] --> Policy["Management Level Policy"]
    Root --> Workload["Workload Management Group"]
    Root --> Sandbox["Sandbox Management Group"]
    Root --> Shared["Shared Services Management Group"]
    Root --> Security["Security Management Group"]

    Workload --> ProdSub["PROD Subscription"]
    Workload --> DevSub["DEV Subscription"]
    Workload --> TestSub["TEST Subscription"]

    ProdSub --> ProdRG["PROD Resource Group"]
    ProdSub --> UatRG["UAT Resource Group"]
    DevSub --> DevRG["DEV Resource Group"]
    TestSub --> TestRG["TEST Resource Group"]

    Sandbox --> TeamA["Team A Subscription"]
    Sandbox --> TeamB["Team B Subscription"]

    Shared --> NetSub["Network Subscription"]
    Shared --> SharedSub["Shared Services Subscription"]
    NetSub --> NetRG["Networking Resource Group"]
    SharedSub --> DevOpsRG["DevOps Tools Resources Group"]
    SharedSub --> ADRG["AD / Domain Controller Resources Group"]

    Security --> SecSub["Security Subscription"]
    SecSub --> SecRG["Security Resource Group"]
    SecRG --> SecCenter["Security Center (Defender for Cloud)"]
```

## Repository Structure

```text
azure-enterprise-landing-zone/
├── modules/
│   ├── management-groups/      # Root, Workload, Sandbox, Shared Services, Security MGs
│   ├── virtual-wan/            # Hub vWAN, VNet Connections, ExpressRoute & VPN Gateways
│   └── security-center/        # Security Subscription, Defender for Cloud & Policy Assignments
├── environments/
│   ├── dev/                    # DEV Subscription & Resource Group configuration
│   ├── uat/                    # UAT Resource Group configuration
│   └── prod/                   # PROD Subscription & Resource Group configuration
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```bash
cd environments/prod
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```
