output "resource_group_name" {
  value = module.resource_group.name
}

output "resource_group_location" {
  value = module.resource_group.location
}

output "web_subnet_id" {
  value = module.subnets["web"].subnet_id
}

output "app_subnet_id" {
  value = module.subnets["app"].subnet_id
}

output "appgw_subnet_id" {
  value = module.subnets["appgw"].subnet_id
}

output "vnet_name" {
  value = module.vnet.name
}

output "bastion_subnet_id" {
  value = module.subnets["AzureBastionSubnet"].subnet_id
}

output "nva_mgmt_subnet_id" {
  value = module.subnets["nva-mgmt"].subnet_id
}

output "nva_trust_subnet_id" {
  value = module.subnets["nva-trust"].subnet_id
}

output "nva_untrust_subnet_id" {
  value = module.subnets["nva-untrust"].subnet_id
}