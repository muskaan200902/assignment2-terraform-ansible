variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "prefix" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "storage_account_uri" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "public_key_path" {
  type = string
}

variable "vm_size" {
  type = string
}

locals {
  linux_vms = {
    "${var.prefix}-u-vm1" = "1"
    "${var.prefix}-u-vm2" = "2"
    "${var.prefix}-u-vm3" = "3"
  }

  common_tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "muskaan"
    ExpirationDate = "2024-12-31"
    Environment    = "Learning"
  }
}
