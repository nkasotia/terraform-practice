variable "load_balancer_name" {
  description = "Internal Load Balancer Name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group Name"
  type        = string
}

variable "location" {
  description = "Azure Region"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID"
  type        = string
}

variable "frontend_private_ip" {
  description = "Frontend Private IP"
  type        = string
}

variable "tags" {
  type = map(string)
}