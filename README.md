# Terraform Multi-Cloud Infrastructure Project

This repository is a hands-on Terraform project designed to build reusable infrastructure across Azure, AWS, and GCP.

The current implementation focuses primarily on Azure and follows a modular architecture where reusable infrastructure components are separated from environment-specific deployments.

## Project Goals

* Learn Terraform through real infrastructure deployment.
* Build reusable Terraform modules.
* Separate shared networking from application/service deployments.
* Use remote Terraform state between infrastructure layers.
* Practice production-style naming, tagging, secrets handling, and RBAC.
* Build an interview-ready Terraform project based on real troubleshooting and architectural decisions.

## Repository Structure

```text
terraform-practice
│
├── environments
│   ├── dev
│   │   ├── azure
│   │   │   ├── dc01
│   │   │   └── networking
│   │   ├── aws
│   │   └── gcp
│   │
│   ├── test
│   └── prod
│
├── modules
│   ├── azure
│   ├── aws
│   └── gcp
│
├── terraform-backend
├── scripts
├── shared
├── docs
└── .github
```

## Azure Architecture

The Azure implementation is divided into two main layers.

### Shared Networking Layer

The shared Azure layer contains resources such as:

* Resource Group
* Virtual Network
* Subnets
* Network Security Groups
* Application Security Groups
* Route Tables

Its Terraform state is stored remotely in Azure Storage.

The networking layer exposes outputs that can be consumed by other Terraform deployments.

### DC01 Layer

The DC01 layer consumes networking outputs using `terraform_remote_state`.

It contains:

* Virtual Machines
* Internal Load Balancer
* External Load Balancer
* Public IPs
* Azure Bastion
* Application Gateway
* Managed Identity
* Key Vault
* RBAC
* NVA / Firewall foundation

This separation allows network infrastructure and service infrastructure to be deployed independently.

## Terraform Modules

Reusable Azure modules currently include:

* Resource Group
* VNet
* Subnet
* Network Security Group
* Application Security Group
* Route Table
* Compute
* Internal Load Balancer
* External Load Balancer
* Bastion
* Application Gateway
* Managed Identity
* Key Vault
* Role Assignment
* NVA / Firewall

Environment-specific Terraform code calls these modules instead of creating the resources directly.

## Remote State

The DC01 environment reads shared network outputs using:

```hcl
data "terraform_remote_state" "network" {
  backend = "azurerm"
}
```

This allows values such as resource group name, location, and subnet IDs to be reused without duplicating configuration.

## Virtual Machine Scaling Pattern

Standard VMs are defined using a local map and `for_each`.

Example:

```hcl
locals {
  vms = {
    web01 = {
      name      = "dev-dc01-web-01"
      role      = "web"
      subnet_id = data.terraform_remote_state.network.outputs.web_subnet_id
    }

    web02 = {
      name      = "dev-dc01-web-02"
      role      = "web"
      subnet_id = data.terraform_remote_state.network.outputs.web_subnet_id
    }
  }
}
```

A new standard VM can therefore be added by adding another entry to the map rather than creating another complete module block.

Specialized marketplace appliances such as Palo Alto, FortiGate, Check Point, or F5 are handled separately because they may require multiple NICs, marketplace plans, special images, licensing, and IP forwarding.

## Secrets Handling

Sensitive passwords must not be stored in Git-tracked Terraform variable files.

For development, the VM administrator password can be supplied through a Terraform environment variable:

```powershell
$env:TF_VAR_admin_password = "your-password"
```

Terraform maps this automatically to:

```hcl
var.admin_password
```

Sensitive variables are marked with:

```hcl
sensitive = true
```

Terraform state must still be protected because sensitive resource values can exist inside the state file.

## Typical Workflow

Format:

```powershell
terraform fmt -recursive
```

Initialize:

```powershell
terraform init
```

Validate:

```powershell
terraform validate
```

Plan:

```powershell
terraform plan
```

Apply:

```powershell
terraform apply
```

Destroy when required:

```powershell
terraform destroy
```

## Current Status

The Azure networking and DC01 architecture are largely built.

The DC01 layer currently includes reusable service modules and an NVA/firewall framework.

Real deployment validation is temporarily dependent on access to an Azure subscription.

AWS and GCP directories are intentionally retained for later stages of the project.

## Future Work

Planned future improvements include:

* Full Azure deployment validation
* Backend pool association for application workloads
* Marketplace NVA implementation
* GitHub Actions CI/CD
* Automated Terraform validation and planning
* AWS implementation
* GCP implementation
* Security automation
* Additional documentation and architecture diagrams
