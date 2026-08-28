data "terraform_remote_state" "network" {
  backend = "azurerm"

  config = {
    resource_group_name  = "tfstate-rg"
    storage_account_name = "tfstate12345nk"
    container_name       = "tfstate"
    key                  = "azure.tfstate"
  }
}