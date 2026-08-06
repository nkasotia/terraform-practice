output "load_balancer_id" {
  value = azurerm_lb.internal_lb.id
}

output "backend_pool_id" {
  value = azurerm_lb_backend_address_pool.backend_web.id
}

output "frontend_private_ip" {
  value = var.frontend_private_ip
}