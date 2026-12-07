terraform {
  required_version = ">= 1.9.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

module "management_groups" {
  source       = "../../modules/management-groups"
  root_mg_name = var.root_mg_name
}

resource "azurerm_resource_group" "prod" {
  name     = "PROD-Resource-Group"
  location = var.location
}
