resource_group_name = "rg-dev-centralindia"
location            = "Central India"
vnet_name           = "vnet-dev"
vnet_address_space  = ["10.10.0.0/16"]
tags = {
  Environment = "dev"
  Owner       = "Nishant"
}
subnets = {
  "web" = {
    address_prefixes = ["10.10.1.0/24"]
  }
  "app" = {
    address_prefixes = ["10.10.2.0/24"]
  }
  "appgw" = {
    address_prefixes = ["10.10.3.0/24"]
    delegation_name    = "appgw-delegation"
    delegation_service = "Microsoft.Network/applicationGateways"
    }
}