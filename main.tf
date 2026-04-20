resource "azurerm_resource_group" "testrg" {
  name     = "restrg"
  location = "centralindia"
}

resource "azurerm_storage_account" "teststore" {
  name                     = "0125teststore"
  resource_group_name      = azurerm_resource_group.testrg.name
  location                 = azurerm_resource_group.testrg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}
