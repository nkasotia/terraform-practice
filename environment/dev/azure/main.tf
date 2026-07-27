module "resource_group" {
  source   = "../../../modules/azure/resource-group"
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "virtual_network" {
  source = "../../../modules/azure/vnet"

  name                = var.vnet_name
  location            = var.location
  resource_group_name = module.resource_group.name

  address_space = var.vnet_address_space

  tags = var.tags
}

module "subnets" {
  source = "../../../modules/azure/subnet"
  for_each = var.subnets
  name = each.key
  resource_group_name = module.resource_group.name
  virtual_network_name = module.virtual_network.vnet_name
  address_prefixes = each.value.address_prefixes
}