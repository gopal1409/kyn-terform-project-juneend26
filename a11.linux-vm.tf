resource "azurerm_linux_virtual_machine" "web_vm" {
  for_each            = var.suzuki
  name                = "${local.resource_name_prefix}-vm${each.key}"
  location            = azurerm_resource_group.myrg.location
  resource_group_name = azurerm_resource_group.myrg.name
  size                = var.vm_size[var.environment] #var.vm_size["dev"] #var.vm_size[var.environment]
  admin_username      = "azureuser"
  network_interface_ids = [
    azurerm_network_interface.web_nic[each.key].id, #like an index value start fom 0
  ]

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("${path.module}/ssh-keys/terraform-azure.pem.pub")
    #path.module will ensure that it is looking for a file in the current module directory"
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  custom_data = filebase64("${path.module}/app/app.sh")
  tags        = local.project_lucky
}