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

module "vms" {
  source   = "../../../../modules/azure/compute"
  for_each = local.vms

  vm_name             = each.value.name
  location            = data.terraform_remote_state.network.outputs.resource_group_location
  resource_group_name = data.terraform_remote_state.network.outputs.resource_group_name
  subnet_id           = each.value.subnet_id

  vm_size        = "Standard_D2als_v7"
  admin_username = var.admin_username
  admin_password = var.admin_password

  tags = {
    environment = "dev"
    role        = each.value.role
    dc          = "dc01"
  }
}