module "nsg" {
  source              = "../../../../modules/azure/network-security-group"
  nsg_name            = "nsg-dc01"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  tags                = var.tags
}

module "asg" {
  source              = "../../../../modules/azure/application-security-group"
  asg_name            = "asg-dc01"
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  tags                = var.tags
}