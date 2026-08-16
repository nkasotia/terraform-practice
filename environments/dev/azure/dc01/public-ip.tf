resource "azurerm_public_ip" "public_ip" {
  name                = "pip-dev-dc01"
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}