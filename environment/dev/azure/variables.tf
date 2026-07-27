variable "resource_group_name" {
  description = "Azure Resource Group"
  type        = string
}

variable "location" {
  description = "Azure Region"
  type        = string
}

variable "tags" {
  description = "Common Tags"
  type        = map(string)
  default = {
    Environment = "Development"
    Owner       = "Nishant"
  }
}

variable "vnet_name" {
  description = "Azure virtual Network name"
  type        = string
}

variable "vnet_address_space" {
  description = "Azure vnet address space"
  type        = list(string)
}

variable "subnets" {
  description = "Azure Subnets"

  type = map(object({
    address_prefixes = list(string)
  }))
}