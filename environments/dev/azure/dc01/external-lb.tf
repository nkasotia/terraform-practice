
/* ========================================================= 
		External Load Balancer 
========================================================= */

module "external_load_balancer" {
  source              = "../../../../modules/azure/network-services/external-load-balancer"
  load_balancer_name  = "elb-dev-dc01"
  resource_group_name = data.terraform_remote_state.network.outputs.resource_group_name
  location            = data.terraform_remote_state.network.outputs.resource_group_location
  public_ip_id        = azurerm_public_ip.external_lb.id
  frontend_name       = "frontend-public"
  backend_pool_name   = "backend-web"
  probe_name          = "http-probe"
  probe_port          = 80
  lb_rule_name        = "http-rule"
  frontend_port       = 80
  backend_port        = 80
  protocol            = "Tcp"

  nat_rules = {
    rdp = {
      frontend_port = 3389
      backend_port  = 3389
      protocol      = "Tcp"
    }
  }
  tags = var.tags
}