output "vnet_id" {
  value = azurerm_virtual_network.this.id
}

output "public_subnet_id" {
  value = azurerm_subnet.public.id
}

output "private_subnet_id" {
  value = azurerm_subnet.private.id
}
output "public_subnet_nsg_association_id" {
  description = "Public subnet NSG association ID (required for Databricks VNet injection)"
  value       = azurerm_subnet_network_security_group_association.public.id
}

output "private_subnet_nsg_association_id" {
  description = "Private subnet NSG association ID (required for Databricks VNet injection)"
  value       = azurerm_subnet_network_security_group_association.private.id
}
