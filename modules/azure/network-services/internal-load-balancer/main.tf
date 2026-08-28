/*
=========================================================
Load Balancer
=========================================================
*/

resource "azurerm_lb" "internal_lb" {
  name                = var.load_balancer_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"

  /*
  =========================================================
  Frontend Configuration
  =========================================================
  */

  frontend_ip_configuration {
    name                          = "frontend-web"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Static"
    private_ip_address            = var.frontend_private_ip
  }

  tags = var.tags
}

/*
=========================================================
Backend Address Pool
=========================================================
*/

resource "azurerm_lb_backend_address_pool" "backend_web" {
  name            = "backend-web"
  loadbalancer_id = azurerm_lb.internal_lb.id
}

/*
=========================================================
Health Probe
=========================================================
*/

resource "azurerm_lb_probe" "http_probe" {
  name            = "http-probe"
  loadbalancer_id = azurerm_lb.internal_lb.id
  protocol        = "Http"
  port            = 80
  request_path    = "/"
}

/*
=========================================================
Load Balancing Rule
=========================================================
*/

resource "azurerm_lb_rule" "http_rule" {
  name                           = "http-rule"
  loadbalancer_id                = azurerm_lb.internal_lb.id
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = "frontend-web"
  backend_address_pool_ids = [
    azurerm_lb_backend_address_pool.backend_web.id
  ]
  probe_id = azurerm_lb_probe.http_probe.id
}

/*
=========================================================
Inbound NAT Rule
=========================================================
*/

resource "azurerm_lb_nat_rule" "rdp_nat" {
  name                           = "rdp-nat"
  resource_group_name            = var.resource_group_name
  loadbalancer_id                = azurerm_lb.internal_lb.id
  protocol                       = "Tcp"
  frontend_port                  = 3389
  backend_port                   = 3389
  frontend_ip_configuration_name = "frontend-web"
}