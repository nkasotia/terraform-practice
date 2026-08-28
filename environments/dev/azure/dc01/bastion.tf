module "bastion" {
  source              = "../../../../modules/azure/network-services/bastion"
  bastion_name        = "bastion-dev-dc01"
  location            = data.terraform_remote_state.network.outputs.resource_group_location
  resource_group_name = data.terraform_remote_state.network.outputs.resource_group_name

  subnet_id    = data.terraform_remote_state.network.outputs.bastion_subnet_id
  public_ip_id = azurerm_public_ip.bastion.id
  tags         = var.tags
}