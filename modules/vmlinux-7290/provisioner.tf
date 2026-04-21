resource "null_resource" "display_hostnames" {
  for_each = azurerm_linux_virtual_machine.linux_vm

  connection {
    type        = "ssh"
    user        = var.admin_username
    private_key = file(replace(var.public_key_path, ".pub", ""))
    host        = azurerm_public_ip.linux_pip[each.key].ip_address
  }

  provisioner "remote-exec" {
    inline = [
      "hostname"
    ]
  }

  depends_on = [
    azurerm_linux_virtual_machine.linux_vm
  ]
}
