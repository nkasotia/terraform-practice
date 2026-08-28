resource "azurerm_public_ip" "external_lb" {
  name                = "pip-dev-dc01-lb"
  location            = data.terraform_remote_state.network.outputs.resource_group_location
  resource_group_name = data.terraform_remote_state.network.outputs.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_public_ip" "bastion" {
  name                = "pip-dev-dc01-bastion"
  location            = data.terraform_remote_state.network.outputs.resource_group_location
  resource_group_name = data.terraform_remote_state.network.outputs.resource_group_name

  allocation_method = "Static"
  sku               = "Standard"

  tags = var.tags
}