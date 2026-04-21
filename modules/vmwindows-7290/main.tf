resource "azurerm_availability_set" "windows_avs" {
  name                         = "${var.prefix}-windows-avs"
  location                     = var.location
  resource_group_name          = var.resource_group_name
  platform_fault_domain_count  = 2
  platform_update_domain_count = 5
  managed                      = true

  tags = local.common_tags
}

resource "azurerm_public_ip" "windows_pip" {
  count               = 1
  name                = "${var.prefix}-w-vm1-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  domain_name_label   = lower("${var.prefix}wvm1")

  tags = local.common_tags
}

resource "azurerm_network_interface" "windows_nic" {
  count               = 1
  name                = "${var.prefix}-w-vm1-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "${var.prefix}-w-vm1-ipconfig"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.windows_pip[count.index].id
  }

  tags = local.common_tags
}

resource "azurerm_windows_virtual_machine" "windows_vm" {
  count               = 1
  name                = "${var.prefix}-w-vm1"
  location            = var.location
  resource_group_name = var.resource_group_name
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  computer_name       = "${var.prefix}-w-vm1"
  availability_set_id = azurerm_availability_set.windows_avs.id
  network_interface_ids = [
    azurerm_network_interface.windows_nic[count.index].id
  ]

  os_disk {
    name                 = "${var.prefix}-w-vm1-osdisk"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2016-Datacenter"
    version   = "latest"
  }

  boot_diagnostics {
    storage_account_uri = var.storage_account_uri
  }

  winrm_listener {
    protocol = "Http"
  }

  tags = local.common_tags
}

resource "azurerm_virtual_machine_extension" "antimalware" {
  count                = 1
  name                 = "${var.prefix}-w-vm1-antimalware"
  virtual_machine_id   = azurerm_windows_virtual_machine.windows_vm[count.index].id
  publisher            = "Microsoft.Azure.Security"
  type                 = "IaaSAntimalware"
  type_handler_version = "1.5"

  settings = <<SETTINGS
{
  "AntimalwareEnabled": true
}
SETTINGS
}
