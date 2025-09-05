# Create an Action Group in the specified resource group and location
resource "azurerm_monitor_action_group" "main" {
  name                = "handson-action-group"
  resource_group_name = azurerm_resource_group.main.name
  short_name          = "handsonag"

  # The location for this resource is implicitly set by the provider
  # but we can add a tag to explicitly demonstrate using the location variable.
  tags = {
    Region = "This resource is in location"
  }
}
