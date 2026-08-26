module "nva_firewall" {
  source = "../../../../modules/azure/nva-firewall"

  name                = "nva-dev-dc01"
  location            = data.terraform_remote_state.network.outputs.resource_group_location
  resource_group_name = data.terraform_remote_state.network.outputs.resource_group_name

  management_subnet_id = data.terraform_remote_state.network.outputs.nva_mgmt_subnet_id
  trust_subnet_id      = data.terraform_remote_state.network.outputs.nva_trust_subnet_id
  untrust_subnet_id    = data.terraform_remote_state.network.outputs.nva_untrust_subnet_id

  vm_size        = "Standard_D4s_v5"
  admin_username = var.admin_username
  admin_password = var.admin_password

  image_publisher = "placeholder"
  image_offer     = "placeholder"
  image_sku       = "placeholder"
  image_version   = "latest"

  marketplace_plan = null

  tags = {
    environment = "dev"
    role        = "nva"
    dc          = "dc01"
  }
}