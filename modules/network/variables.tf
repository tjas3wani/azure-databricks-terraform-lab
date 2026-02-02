variable "resource_group_name" {
  description = "Resource group where network will be created"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "vnet_name" {
  description = "Virtual Network name"
  type        = string
}

variable "vnet_address_space" {
  description = "VNet CIDR"
  type        = list(string)
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type        = list(string)
}

variable "private_subnet_cidr" {
  description = "Private subnet CIDR"
  type        = list(string)
}


