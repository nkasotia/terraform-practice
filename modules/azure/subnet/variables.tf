variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "virtual_network_name" {
  type = string
}

variable "address_prefixes" {
  type = list(string)
}

variable "delegation_name" {
  type    = string
  default = null
}

variable "delegation_service" {
  type    = string
  default = null
}