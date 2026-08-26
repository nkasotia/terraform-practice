module "application_gateway" {
  source = "../../../../modules/azure/network-services/application-gateway"

  application_gateway_name = "appgw-dev-dc01"
  resource_group_name      = data.terraform_remote_state.network.outputs.resource_group_name
  location                 = data.terraform_remote_state.network.outputs.resource_group_location

  subnet_id = data.terraform_remote_state.network.outputs.appgw_subnet_id

  enable_public_ip = false
  public_ip_id     = null

  frontend_port = 80
  backend_port  = 80

  backend_address = "10.10.2.10"

  tags = var.tags
}