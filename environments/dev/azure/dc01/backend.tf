terraform {
  backend "azurerm" {
    resource_group_name  = "tfstate-rg"
    storage_account_name = "tfstate12345nk"
    container_name       = "tfstate"
    key                  = "dc01.tfstate"
  }
}