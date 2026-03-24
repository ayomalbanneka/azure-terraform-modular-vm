resource "azurerm_resource_group" "az-rg" {
  name     = var.resource_group_name
  location = var.location
}