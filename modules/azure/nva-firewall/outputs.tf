output "management_nic_id" {
  value = azurerm_network_interface.management.id
}

output "trust_nic_id" {
  value = azurerm_network_interface.trust.id
}

output "untrust_nic_id" {
  value = azurerm_network_interface.untrust.id
}

output "management_private_ip" {
  value = azurerm_network_interface.management.private_ip_address
}

output "trust_private_ip" {
  value = azurerm_network_interface.trust.private_ip_address
}

output "untrust_private_ip" {
  value = azurerm_network_interface.untrust.private_ip_address
}

output "vm_id" {
  value = azurerm_linux_virtual_machine.this.id
}

output "vm_name" {
  value = azurerm_linux_virtual_machine.this.name
}