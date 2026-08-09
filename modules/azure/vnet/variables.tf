variable "name" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "address_space" {
  type = list(string)
}

variable "dns_server" {
  type    = list(string)
  default = []
}

variable "ddos_protection_plan_id" {
  type    = string
  default = null
}
variable "tags" {
  type    = map(string)
  default = {}
}