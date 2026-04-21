variable "location" {
  default = "canadacentral"
}

variable "resource_group_name" {
  default = "n01757290-RG"
}

variable "prefix" {
  default = "n01757290"
}

variable "admin_username" {
  default = "n01757290"
}

variable "vm_size" {
  default = "Standard_D2s_v3"
}

variable "public_key_path" {
  default = "/home/n01757290/.ssh/id_rsa_azure.pub"
}

variable "admin_password" {
  sensitive = true
}

variable "db_admin" {
  type = string
}

variable "db_password" {
  sensitive = true
}
