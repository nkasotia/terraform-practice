module "internal_load_balancer" {}

module "external_load_balancer" {
  source = "../../../modules/azure/network-services/external-load-balancer"
  load_balancer_name = "elb-web"
  location = module.resource_group.location
  resource_group_name = module.resource_group.resource_group_name
  public_ip_id = module.public_ip.public_ip_id
  frontend_name = "PublicFrontend"
  backend_pool_name = "BackendPool"
  probe_name = "HTTP-Probe"
  probe_port = 80
  lb_rule_name = "HTTP"
  frontend_port = 80
  backend_port = 80
  protocol = "Tcp"
  nat_rules = {
    SSH = {
      frontend_port = 50001
      backend_port = 22
      protocol = "Tcp"
    }
  }
  tags = var.tags
}

module "application_gateway" {}

module "bastion" {
  source = "../../../modules/azure/network-services/bastion"
  bastion_name = "bastion-dev"
  location = module.resource_group.location
  resource_group_name = module.resource_group.resource_group_name
  subnet_id = module.bastion_subnet.subnet_id
  public_ip_id = module.public_ip.public_ip_id

  tags = var.tags
}