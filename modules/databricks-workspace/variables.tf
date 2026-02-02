variable "resource_group_name" {
  description = "Resource group for Databricks workspace"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "workspace_name" {
  description = "Databricks workspace name"
  type        = string
}

variable "vnet_id" {
  description = "Virtual network ID for VNet injection"
  type        = string
}

variable "private_subnet_name" {
  description = "Private subnet name for Databricks"
  type        = string
}

variable "public_subnet_name" {
  description = "Public subnet name for Databricks"
  type        = string
}
