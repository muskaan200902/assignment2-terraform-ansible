output "windows_avs_name" {
  value = azurerm_availability_set.windows_avs.name
}

output "windows_hostname" {
  value = azurerm_windows_virtual_machine.windows_vm[0].name
}

output "windows_fqdn" {
  value = azurerm_public_ip.windows_pip[0].fqdn
}

output "windows_private_ip" {
  value = azurerm_network_interface.windows_nic[0].private_ip_address
}

output "windows_public_ip" {
  value = azurerm_public_ip.windows_pip[0].ip_address
}

output "windows_vm_id" {
  value = azurerm_windows_virtual_machine.windows_vm[0].id
}
