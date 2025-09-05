# Create a storage account
resource "azurerm_storage_account" "main" {
  name                     = "handsonstorageaccunique" # Change to a unique name
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

# Create a storage queue
resource "azurerm_storage_queue" "main" {
  name                 = "handson-queue"
  storage_account_name = azurerm_storage_account.main.name
}

# Create a storage blob container
resource "azurerm_storage_container" "main" {
  name                  = "handson-blob-container"
  storage_account_name  = azurerm_storage_account.main.name
  container_access_type = "private"
}
