output "linux_disk_ids" {
  value = azurerm_managed_disk.linux_disks[*].id
}

output "windows_disk_id" {
  value = azurerm_managed_disk.windows_disk.id
}
