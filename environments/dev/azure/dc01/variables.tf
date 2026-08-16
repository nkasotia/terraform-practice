variable "resource_group_name" {
  description = "Resource Group name for DC01"
  type        = string
}

variable "location" {
  description = "Azure region for DC01"
  type        = string
}

variable "virtual_network_name" {
  description = "VNet name for DC01"
  type        = string
}

variable "address_space" {
  description = "VNet address space"
  type        = list(string)
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}