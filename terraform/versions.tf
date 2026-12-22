terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  # Configure these values for a storage account/container created in advance.
  backend "azurerm" {
    resource_group_name  = "REPLACE_WITH_STATE_RESOURCE_GROUP"
    storage_account_name = "REPLACE_WITH_STATE_STORAGE_ACCOUNT"
    container_name       = "tfstate"
    key                  = "aks/terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}
