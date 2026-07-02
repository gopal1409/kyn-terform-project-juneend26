terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "gopal-storage1"
    storage_account_name = "terraformstoragego"
    container_name       = "tfstate"
    key                  = "sky-project-modules.tfstate"
  }
}

provider "azurerm" {
  features {}
}
