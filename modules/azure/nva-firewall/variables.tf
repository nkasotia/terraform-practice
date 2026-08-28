variable "name" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "management_subnet_id" {
  type = string
}

variable "trust_subnet_id" {
  type = string
}

variable "untrust_subnet_id" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "vm_size" {
  description = "Azure VM size for the NVA"
  type        = string
}

variable "admin_username" {
  description = "Administrator username"
  type        = string
}

variable "admin_password" {
  description = "Administrator password"
  type        = string
  sensitive   = true
}

variable "image_publisher" {
  description = "Marketplace image publisher"
  type        = string
}

variable "image_offer" {
  description = "Marketplace image offer"
  type        = string
}

variable "image_sku" {
  description = "Marketplace image SKU"
  type        = string
}

variable "image_version" {
  description = "Marketplace image version"
  type        = string
  default     = "latest"
}

variable "marketplace_plan" {
  description = "Marketplace purchase plan when required"
  type = object({
    name      = string
    product   = string
    publisher = string
  })

  default = null
}