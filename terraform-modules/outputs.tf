output "resource_group_name" {
  description = "The name of the resource group."
  value       = module.resource_group.name
}

output "resource_group_location" {
  description = "The location of the resource group."
  value       = module.resource_group.location
}

output "virtual_network_name" {
  description = "The name of the virtual network."
  value       = module.networking.virtual_network_name
}

output "subnet_name" {
  description = "The name of the subnet."
  value       = module.networking.subnet_name
}

output "local_tags" {
  description = "The tags defined in the local block."
  value       = local.project_lucky
}

output "public_ip_address" {
  description = "The public IP address."
  value       = module.backend.public_ip_address
}

output "vault_uri" {
  description = "The existing Key Vault URI."
  value       = module.backend.vault_uri
}
