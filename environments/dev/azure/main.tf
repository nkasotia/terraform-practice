module "resource_group" {
  source   = "../../../modules/azure/resource-group"
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "vnet" {
  source              = "../../../modules/azure/vnet"
  name                = var.vnet_name
  location            = var.location
  resource_group_name = module.resource_group
  address_space       = var.vnet_address_space
  tags                = var.tags
}

module "subnets" {
  source               = "../../../modules/azure/subnet"
  for_each             = var.subnets
  name                 = each.key
  resource_group_name  = module.resource_group.name
  virtual_network_name = module.vnet.name
  address_prefixes     = each.value.address_prefixes
}

module "nsg" {
  source              = "../../../modules/azure/network-security-group"
  name                = "nsg-${var.vnet_name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  security_rules      = var.security_rules
  tags                = var.tags
}

module "asg" {
  source              = "../../../modules/azure/application-security-group"
  name                = "asg-${var.vnet_name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

module "route_table" {
  source              = "../../../modules/azure/route-table"
  name                = "route-${var.vnet_name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
  routes              = var.routes
}