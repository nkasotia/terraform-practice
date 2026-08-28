module "key_vault" {
  source              = "../../../../modules/azure/key-vault"
  name                = "key-dev-dc01-nk"
  location            = data.terraform_remote_state.network.outputs.resource_group_location
  resource_group_name = data.terraform_remote_state.network.outputs.resource_group_name
  tags                = var.tags
}