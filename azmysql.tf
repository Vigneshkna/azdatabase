# Create an Azure Database for MySQL server
resource "azurerm_mysql_flexible_server" "main" {
  name                   = "handson-mysql-server-unique"
  resource_group_name    = azurerm_resource_group.main.name
  location               = azurerm_resource_group.main.location
  administrator_login    = "mysqladmin"
  administrator_password = "Password1234!"
  sku_name               = "B_Standard_B1ms"
  version                = "8.0.21"
  storage_mb             = 32768
}
