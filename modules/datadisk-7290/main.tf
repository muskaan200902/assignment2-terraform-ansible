resource "azurerm_managed_disk" "linux_disks" {
  count                = length(var.linux_vm_ids)
  name                 = "${var.prefix}-linux-disk-${count.index}"
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 10

  tags = local.common_tags
}

resource "azurerm_virtual_machine_data_disk_attachment" "linux_attach" {
  count              = length(var.linux_vm_ids)
  managed_disk_id    = azurerm_managed_disk.linux_disks[count.index].id
  virtual_machine_id = var.linux_vm_ids[count.index]
  lun                = count.index
  caching            = "ReadWrite"
}

resource "azurerm_managed_disk" "windows_disk" {
  name                 = "${var.prefix}-windows-disk"
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 10

  tags = local.common_tags
}

resource "azurerm_virtual_machine_data_disk_attachment" "windows_attach" {
  managed_disk_id    = azurerm_managed_disk.windows_disk.id
  virtual_machine_id = var.windows_vm_id
  lun                = 0
  caching            = "ReadWrite"
}
