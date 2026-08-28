module "managed_identity" {
  source = "../../../../modules/azure/managed-identity"

  name                = "id-dev-dc01"
  location            = data.terraform_remote_state.network.outputs.resource_group_location
  resource_group_name = data.terraform_remote_state.network.outputs.resource_group_name

  tags = var.tags
}