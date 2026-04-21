terraform {
  backend "azurerm" {
    resource_group_name  = "tfstate-n01757290-rg"
    storage_account_name = "tfstaten01757290sa"
    container_name       = "tfstatefiles"
    key                  = "assignment1.tfstate"
  }
}
