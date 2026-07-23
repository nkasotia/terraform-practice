output "resource_group_name" {
  value = module.resource_group.name
}

output "resource_group_id" {
  value = module.resource_group.id
}

output "location" {
  value = module.resource_group.location
}


output "vnet_name" {
  value = module.virtual_network.vnet_name
}

output "vnet_id" {
  value = module.virtual_network.vnet_id
}