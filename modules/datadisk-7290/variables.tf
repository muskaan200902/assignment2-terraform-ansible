variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "prefix" {
  type = string
}

variable "linux_vm_ids" {
  type = list(string)
}

variable "windows_vm_id" {
  type = string
}

locals {
  common_tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "muskaan"
    ExpirationDate = "2024-12-31"
    Environment    = "Learning"
  }
}
