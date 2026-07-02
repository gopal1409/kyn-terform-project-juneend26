resource "azurerm_resource_group" "myrg" {
  name     = "${var.resource_name_prefix}-${var.name}"
  location = var.location
  tags     = var.tags
}
