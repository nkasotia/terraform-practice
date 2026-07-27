resource_group_name = "rg_dev_centralindia"
location            = "Central India"

tags = {
  Environment = "Development"
  Project     = "Terraform-Practice"
  Owner       = "Nishant"
}

vnet_name = "vnet_dev_network"

vnet_address_space = [
  "10.0.0.0/16"
]

subnets = {
    management = {
    address_prefixes = [
      "10.10.1.0/24"
    ]
  }
  application = {
    address_prefixes = [
      "10.10.2.0/24"
    ]
  }
}