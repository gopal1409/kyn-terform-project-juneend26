resource "azurerm_public_ip" "web_vm_publicip" {
  name                = "${var.resource_name_prefix}-publicip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

data "azurerm_key_vault" "existing_kv" {
  name                = "gopal-vault"
  resource_group_name = "gopal-win-vault"
}

data "azurerm_key_vault_secret" "vm_password" {
  name         = "win-pass"
  key_vault_id = data.azurerm_key_vault.existing_kv.id
}
