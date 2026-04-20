terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.69.0"
    }
  }

  backend "azurerm" {
    use_oidc             = true                                   # Can also be set via `ARM_USE_OIDC` environment variable.
    tenant_id            = "69c03be7-5e1e-462a-b150-7b4be4b18eb5" # Can also be set via `ARM_TENANT_ID` environment variable.
    subscription_id      = "20bc471f-036b-4fd0-8fa6-1613aa57494a" # Can also be set via `ARM_SUBSCRIPTION_ID` environment variable.
    resource_group_name  = "restrg"                               # Can be passed via `-backend-config=`"resource_group_name=<resource group name>"` in the `init` command.
    storage_account_name = "0125teststore"                        # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "testcontainer"                        # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
    key                  = "test.terraform.tfstate"               # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
  }
}

provider "azurerm" {
  features {}
}
