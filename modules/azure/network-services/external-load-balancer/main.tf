resource "azurerm_lb" "elb" {
  name                = var.load_balancer_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"

  #############################
  # Frontend IP Configuration
  #############################

  frontend_ip_configuration {
    name                 = var.frontend_name
    public_ip_address_id = var.public_ip_id
  }
  tags = var.tags
}

#############################
# Backend Address Pool
#############################
resource "azurerm_lb_backend_address_pool" "backend" {
  loadbalancer_id = azurerm_lb.elb.id
  name            = var.backend_pool_name
}

#############################
# Health Probe
#############################

resource "azurerm_lb_probe" "probe" {
  loadbalancer_id = azurerm_lb.elb.id
  name            = var.probe_name
  protocol        = var.protocol
  port            = var.probe_port
}

#############################
# Load Balancing Rules
#############################

resource "azurerm_lb_rule" "rule" {
  loadbalancer_id                = azurerm_lb.elb.id
  name                           = var.lb_rule_name
  protocol                       = var.protocol
  frontend_port                  = var.frontend_port
  backend_port                   = var.backend_port
  frontend_ip_configuration_name = var.frontend_name
  backend_address_pool_ids = [
    azurerm_lb_backend_address_pool.backend.id
  ]
  probe_id = azurerm_lb_probe.probe.id
}

#############################
# NAT Rules
#############################

resource "azurerm_lb_nat_rule" "nat" {
  for_each                       = var.nat_rules
  resource_group_name            = var.resource_group_name
  loadbalancer_id                = azurerm_lb.elb.id
  name                           = each.key
  protocol                       = each.value.protocol
  frontend_port                  = each.value.frontend_port
  backend_port                   = each.value.backend_port
  frontend_ip_configuration_name = var.frontend_name
}