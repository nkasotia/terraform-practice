variable "application_gateway_name" {
  description = "APGW name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "AZ"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID"
  type        = string
}

variable "public_ip_id" {
  description = "Optional Public IP ID"
  type        = string
  default     = null
}

variable "enable_public_ip" {
  description = "Whether to enable a public IP for the Application Gateway"
  type        = bool
  default     = false
}

variable "frontend_port" {
  description = "Frontend port for the Application Gateway"
  type        = number
  default     = 80
}

variable "backend_port" {
  description = "Backend port for the Application Gateway"
  type        = number
  default     = 80
}

variable "backend_address" {
  description = "Backend address for the Application Gateway"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to apply to the Application Gateway"
  type        = map(string)
  default     = {}
}

variable "delegation_name" {
  type    = string
  default = null
}

variable "delegation_service" {
  type    = string
  default = null
}