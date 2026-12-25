terraform {
  required_version = "~> 1.6"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }

    http = {
      source  = "hashicorp/http"
      version = "~> 3.2"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "sttfstatecbfc3b"
    container_name       = "tfstate"
    key                  = "p1/terraform.tfstate"
    use_azuread_auth     = true
    subscription_id      = "a74e75e9-e952-414a-bcb8-79b1b268c3fc"
    tenant_id            = "097641b6-e99f-4592-88b3-b555d527819b"
  }
}

provider "azurerm" {
  features {}
}