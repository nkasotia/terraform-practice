module "resource_group" {
  source = "../../../../modules/azure/resource-group"
  resource_group_name = var.resource_group_name.this
  location = var.location
  tags = var.tags
}

module "vnet" {
  source = "../../../../modules/azure/vnet"
  vnet_name = var.virtual_network_name.this
  address_space = var.address_space
  resource_group_name = module.resource_group.resource_group_name
  location = module.resource_group.location
  tags = var.tags
}

module "subnet_web" {
  source = "../../../../modules/azure/subnet"
  subnet_name = "snet-web"
  subnet_prefix = "10.10.1.0/24"
  virtual_network_name = module.vnet.vnet_name
  resource_group_name = module.resource_group.resource_group_name
}

module "internal_load_balancer" {
  source = "../../../../modules/azure/network-services/internal-load-balancer"
  load_balancer_name = "ilb-web"
  location = module.resource_group.location
  resource_group_name = module.resource_group.resource_group_name
  subnet_id = module.subnet_web.subnet_id
  frontend_private_ip = "10.10.1.10"
  tags = var.tags
}