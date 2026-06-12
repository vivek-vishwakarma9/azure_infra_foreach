terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.56.0"
    }
  }
  # backend "azurerm" {
  #   storage_account_name = "stg232"
  #   resource_group_name = "vivek_rg212"
  #   key = "terraform.tfstate"
  #   container_name = "statefile"
  # }
}


provider "azurerm" {
  features {}
  subscription_id = "2af63522-f4cf-47c6-a535-08dbd21adcad"
}