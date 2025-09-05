# Create an Azure Cache for Redis
resource "azurerm_redis_cache" "main" {
  name                = "handson-redis-cache-unique" # Change to a unique name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  capacity            = 2
  family              = "C"
  sku_name            = "Basic"
  enable_non_ssl_port = false
  minimum_tls_version = "1.2"
}
