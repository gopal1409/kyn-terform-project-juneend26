output "public_ip_id" {
  description = "The public IP ID."
  value       = azurerm_public_ip.web_vm_publicip.id
}

output "public_ip_address" {
  description = "The public IP address."
  value       = azurerm_public_ip.web_vm_publicip.ip_address
}

output "vault_uri" {
  description = "The existing Key Vault URI."
  value       = data.azurerm_key_vault.existing_kv.vault_uri
}
