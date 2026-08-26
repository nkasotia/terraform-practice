resource "azurerm_network_interface" "management" {
    name                = "${var.name}-mgmt-nic"
    location            = var.location
    resource_group_name = var.resource_group_name

    ip_configuration {
        name                          = "management"
        subnet_id                     = var.management_subnet_id
        private_ip_address_allocation = "Dynamic"
    }
    tags = var.tags
}

resource "azurerm_network_interface" "trust" {
    name                = "${var.name}-trust-nic"
    location            = var.location
    resource_group_name = var.resource_group_name

    ip_forwarding_enabled = true

    ip_configuration {
        name                          = "trust"
        subnet_id                     = var.trust_subnet_id
        private_ip_address_allocation = "Dynamic"
    }
    tags = var.tags
}

resource "azurerm_network_interface" "untrust" {
    name                = "${var.name}-untrust-nic"
    location            = var.location
    resource_group_name = var.resource_group_name

    ip_forwarding_enabled = true

    ip_configuration {
        name                          = "untrust"
        subnet_id                     = var.untrust_subnet_id
        private_ip_address_allocation = "Dynamic"
    }
    tags = var.tags
}

resource "azurerm_linux_virtual_machine" "this" {
    name                = var.name
    location            = var.location
    resource_group_name = var.resource_group_name
    size                = var.vm_size
    admin_username      = var.admin_username
    admin_password      = var.admin_password

    disable_password_authentication = false

    network_interface_ids = [
        azurerm_network_interface.management.id,
        azurerm_network_interface.trust.id,
        azurerm_network_interface.untrust.id,
    ]

    os_disk {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
    }

    source_image_reference {
        publisher = var.image_publisher
        offer     = var.image_offer
        sku       = var.image_sku
        version   = "latest"
    }

    dynamic "plan" {
        for_each = var.marketplace_plan == null ? [] : [var.marketplace_plan]
        content {
            name      = plan.value.name
            publisher = plan.value.publisher
            product   = plan.value.product
        }
    }

    tags = var.tags
}