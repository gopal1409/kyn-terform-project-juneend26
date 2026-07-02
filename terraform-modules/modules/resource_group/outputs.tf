output "name" {
  description = "The resource group name."
  value       = azurerm_resource_group.myrg.name
}

output "location" {
  description = "The resource group location."
  value       = azurerm_resource_group.myrg.location
}
