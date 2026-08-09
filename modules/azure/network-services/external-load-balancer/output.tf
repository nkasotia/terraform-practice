output "load_balancer_id" {
  value = azurerm_lb.elb.id
}

output "backend_pool_id" {
  value = azurerm_lb_backend_address_pool.backend.id
}