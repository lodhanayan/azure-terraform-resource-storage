terraform {
  required_version = ">= 1.14.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.0.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-for-storage-nay"
    storage_account_name = "storagemodulelabnay02"
    container_name       = "storagemodulelabnaycontainer"
    key                  = "prod_terraform.tfstate"
  }
}
provider "azurerm" {
  features {}
}
