resource "azurerm_availability_set" "linux_avs" {
  name                         = "${var.prefix}-linux-avs"
  location                     = var.location
  resource_group_name          = var.resource_group_name
  platform_fault_domain_count  = 2
  platform_update_domain_count = 5
  managed                      = true

  tags = local.common_tags
}

resource "azurerm_public_ip" "linux_pip" {
  for_each            = local.linux_vms
  name                = "${each.key}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  domain_name_label   = lower(replace(each.key, "-", ""))

  tags = local.common_tags
}

resource "azurerm_network_interface" "linux_nic" {
  for_each            = local.linux_vms
  name                = "${each.key}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "${each.key}-ipconfig"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.linux_pip[each.key].id
  }

  tags = local.common_tags
}

resource "azurerm_linux_virtual_machine" "linux_vm" {
  for_each            = local.linux_vms
  name                = each.key
  location            = var.location
  resource_group_name = var.resource_group_name
  size                = var.vm_size
  admin_username      = var.admin_username
  network_interface_ids = [
    azurerm_network_interface.linux_nic[each.key].id
  ]
  availability_set_id = azurerm_availability_set.linux_avs.id

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(var.public_key_path)
  }

  os_disk {
    name                 = "${each.key}-osdisk"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "OpenLogic"
    offer     = "CentOS"
    sku       = "8_2"
    version   = "latest"
  }

  computer_name                   = each.key
  disable_password_authentication = true

  boot_diagnostics {
    storage_account_uri = var.storage_account_uri
  }

  tags = local.common_tags
}

resource "azurerm_virtual_machine_extension" "network_watcher" {
  for_each             = local.linux_vms
  name                 = "${each.key}-networkwatcher"
  virtual_machine_id   = azurerm_linux_virtual_machine.linux_vm[each.key].id
  publisher            = "Microsoft.Azure.NetworkWatcher"
  type                 = "NetworkWatcherAgentLinux"
  type_handler_version = "1.4"
}

resource "azurerm_virtual_machine_extension" "azure_monitor" {
  for_each             = local.linux_vms
  name                 = "${each.key}-azmonitor"
  virtual_machine_id   = azurerm_linux_virtual_machine.linux_vm[each.key].id
  publisher            = "Microsoft.Azure.Monitor"
  type                 = "AzureMonitorLinuxAgent"
  type_handler_version = "1.40"
}
