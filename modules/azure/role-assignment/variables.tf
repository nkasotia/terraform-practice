variable "scope" {
  description = "Scope where the role assignment will be applied"
  type        = string
}

variable "role_definition_name" {
  description = "Azure RBAC role name"
  type        = string
}

variable "principal_id" {
  description = "Principal ID receiving the role"
  type        = string
}