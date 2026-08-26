/* ========================================================= 
		Internal Load Balancer 
========================================================= */

module "internal_load_balancer" {
  source              = "../../../../modules/azure/network-services/internal-load-balancer"
  load_balancer_name  = "ilb-dev-dc01"
  resource_group_name = data.terraform_remote_state.network.outputs.resource_group_name
  location            = data.terraform_remote_state.network.outputs.resource_group_location
  subnet_id           = data.terraform_remote_state.network.outputs.web_subnet_id
  frontend_private_ip = "10.10.1.10"
  tags                = var.tags
}

