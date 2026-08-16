module "internal_load_balancer" {
  source = "../../../../modules/azure/network-services/internal-load-balancer"

  load_balancer_name  = "ilb-web"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location

  subnet_id           = module.subnet_web.subnet_id
  frontend_private_ip = "10.10.1.10"

  tags = var.tags
}

module "external_load_balancer" {
  source              = "../../../../modules/azure/network-services/external-load-balancer"
  load_balancer_name  = "elb-web"
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  public_ip_id        = azurerm_public_ip.public_ip.id
  frontend_name       = "PublicFrontend"
  backend_pool_name   = "BackendPool"
  probe_name          = "HTTP-Probe"
  probe_port          = 80
  lb_rule_name        = "HTTP"
  frontend_port       = 80
  backend_port        = 80
  protocol            = "Tcp"
  nat_rules = {
    SSH = {
      frontend_port = 50001
      backend_port  = 22
      protocol      = "Tcp"
    }
  }
  tags = var.tags
}




module "bastion" {
  source              = "../../../../modules/azure/network-services/bastion"
  bastion_name        = "bastion-dev"
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  subnet_id           = module.bastion_subnet.subnet_id
  public_ip_id        = azurerm_public_ip.public_ip.id

  tags = var.tags
}