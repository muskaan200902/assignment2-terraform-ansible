variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "prefix" {
  type = string
}

variable "db_admin" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

locals {
  common_tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "muskaan"
    ExpirationDate = "2024-12-31"
    Environment    = "Learning"
  }
}
