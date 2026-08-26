# DC01 Terraform Deployment

This directory contains the Terraform configuration for the **DC01 application/service layer** in the Azure development environment.

It consumes networking information from the shared Azure network Terraform state and deploys DC01-specific services such as virtual machines, load balancers, Bastion, Application Gateway, Managed Identity, Key Vault, RBAC, and an NVA/firewall foundation.

## Architecture

```text
Shared Azure Network State
        |
        v
terraform_remote_state.network
        |
        v
DC01
├── Virtual Machines
├── Internal Load Balancer
├── External Load Balancer
├── Azure Bastion
├── Application Gateway
├── Managed Identity
├── Key Vault
├── RBAC
└── NVA / Firewall
```

## Remote State Dependency

DC01 reads networking information from the Azure network Terraform state:

```hcl
data "terraform_remote_state" "network" {
  backend = "azurerm"

  config = {
    resource_group_name  = "tfstate-rg"
    storage_account_name = "tfstate12345nk"
    container_name       = "tfstate"
    key                  = "azure.tfstate"
  }
}
```

This allows DC01 to reuse outputs such as:

```hcl
data.terraform_remote_state.network.outputs.resource_group_name
data.terraform_remote_state.network.outputs.resource_group_location
data.terraform_remote_state.network.outputs.web_subnet_id
data.terraform_remote_state.network.outputs.app_subnet_id
data.terraform_remote_state.network.outputs.appgw_subnet_id
data.terraform_remote_state.network.outputs.bastion_subnet_id
```

## Files

* `main.tf` — reads the shared network remote state.
* `compute.tf` — creates DC01 virtual machines using the reusable compute module.
* `internal-lb.tf` — deploys the internal Azure Load Balancer.
* `external-lb.tf` — deploys the external/public Azure Load Balancer.
* `public-ip.tf` — creates public IP addresses for services such as the external Load Balancer and Bastion.
* `bastion.tf` — deploys Azure Bastion.
* `application-gateway.tf` — deploys the Application Gateway.
* `identity.tf` — creates a user-assigned Managed Identity.
* `key-vault.tf` — deploys Azure Key Vault.
* `rbac.tf` — assigns RBAC permissions between the Managed Identity and Key Vault.
* `nva-firewall.tf` — defines the reusable NVA/firewall deployment.
* `variables.tf` — defines DC01 input variables.
* `terraform.tfvars` — contains non-sensitive DC01 variable values.
* `backend.tf` — configures the Terraform backend.
* `providers.tf` — configures Terraform providers.
* `versions.tf` — defines Terraform/provider version requirements.
* `output.tf` — reserved for DC01 outputs when required.

## VM Deployment

Virtual machines are defined using a local map and `for_each`.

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

To add another standard VM, add another entry to the `vms` map rather than creating another separate module block.

## Password Handling

The VM administrator password must not be stored inside `terraform.tfvars`.

Set it in PowerShell before running Terraform:

```powershell
$env:TF_VAR_admin_password = "your-password"
```

Terraform automatically maps this value to:

```hcl
var.admin_password
```

The password variable is marked as sensitive.

## NVA / Firewall

The NVA module is designed for marketplace network appliances such as:

* Palo Alto Networks
* Fortinet FortiGate
* Check Point
* F5

The current NVA configuration contains placeholder Marketplace image values.

These must be replaced with the appropriate publisher, offer, SKU, plan, and version before deployment.

The NVA design supports separate:

* Management subnet
* Trust subnet
* Untrust subnet

This keeps network appliances separate from ordinary VM deployments.

## Deployment Sequence

Run Terraform from the project root.

Initialize:

```powershell
terraform -chdir=environments/dev/azure/dc01 init
```

Format:

```powershell
terraform -chdir=environments/dev/azure/dc01 fmt
```

Validate:

```powershell
terraform -chdir=environments/dev/azure/dc01 validate
```

Create a plan:

```powershell
terraform -chdir=environments/dev/azure/dc01 plan
```

Apply:

```powershell
terraform -chdir=environments/dev/azure/dc01 apply
```

Destroy when required:

```powershell
terraform -chdir=environments/dev/azure/dc01 destroy
```

## Important Notes

The shared networking layer must exist before DC01 is deployed because DC01 depends on outputs from the network remote state.

The NVA/firewall configuration should not be deployed until valid Azure Marketplace image details have been provided.

Sensitive credentials should never be committed to Git.

Terraform state must be protected because sensitive resource attributes can still exist inside the state even when Terraform variables are marked as sensitive.
