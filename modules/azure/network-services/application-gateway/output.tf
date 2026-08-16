output "application_gateway_id" {
  value = azurerm_application_gateway.this.id
}

output "application_gateway_name" {
  value = azurerm_application_gateway.this.name
}

output "frontend_private_ip" {
  value = azurerm_application_gateway.this.frontend_ip_configuration[0].private_ip_address
}

