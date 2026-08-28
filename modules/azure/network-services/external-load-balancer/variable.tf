variable "load_balancer_name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "public_ip_id" {
  type = string
}

variable "frontend_name" {
  type = string
}

variable "backend_pool_name" {
  type = string
}

variable "probe_name" {
  type = string
}

variable "probe_port" {
  type = number
}

variable "lb_rule_name" {
  type = string
}

variable "frontend_port" {
  type = number
}

variable "backend_port" {
  type = number
}

variable "protocol" {
  type = string
}

variable "nat_rules" {
  type = map(object({
    frontend_port = number
    backend_port  = number
    protocol      = string
  }))
}

variable "tags" {
  type    = map(string)
  default = {}
}