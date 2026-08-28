resource "azurerm_application_gateway" "this" {
  name                = var.application_gateway_name
  location            = var.location
  resource_group_name = var.resource_group_name

  sku {
    name     = "Standard_v2"
    tier     = "Standard_v2"
    capacity = 1
  }

  gateway_ip_configuration {
    name      = "appgw-ip-config"
    subnet_id = var.subnet_id
  }

  frontend_ip_configuration {
    name                          = "private-frontend"
    subnet_id                     = var.subnet_id
    private_ip_address            = "10.10.3.10"
    private_ip_address_allocation = "Static"
  }

  dynamic "frontend_ip_configuration" {
    for_each = var.enable_public_ip ? [1] : []

    content {
      name                 = "public-frontend"
      public_ip_address_id = var.public_ip_id
    }
  }

  frontend_port {
    name = "frontend-port"
    port = var.frontend_port
  }

  backend_address_pool {
    name = "backend-pool"

    ip_addresses = [var.backend_address]
  }

  backend_http_settings {
    name                  = "backend-http-settings"
    cookie_based_affinity = "Disabled"
    port                  = var.backend_port
    protocol              = "Http"
    request_timeout       = 30
  }

  probe {
    name                = "health-probe"
    protocol            = "Http"
    path                = "/"
    interval            = 30
    timeout             = 30
    unhealthy_threshold = 3

    pick_host_name_from_backend_http_settings = true
  }

  http_listener {
    name                           = "http-listener"
    frontend_ip_configuration_name = "private-frontend"
    frontend_port_name             = "frontend-port"
    protocol                       = "Http"
  }

  request_routing_rule {
    name                       = "routing-rule"
    rule_type                  = "Basic"
    http_listener_name         = "http-listener"
    backend_address_pool_name  = "backend-pool"
    backend_http_settings_name = "backend-http-settings"
    priority                   = 100
  }

  tags = var.tags
}