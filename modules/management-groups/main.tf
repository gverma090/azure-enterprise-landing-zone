resource "azurerm_management_group" "root" {
  display_name = var.root_mg_name
}

resource "azurerm_management_group" "workload" {
  display_name               = "Workload Management Group"
  parent_management_group_id = azurerm_management_group.root.id
}

resource "azurerm_management_group" "sandbox" {
  display_name               = "Sandbox Management Group"
  parent_management_group_id = azurerm_management_group.root.id
}

resource "azurerm_management_group" "shared_services" {
  display_name               = "Shared Services Management Group"
  parent_management_group_id = azurerm_management_group.root.id
}

resource "azurerm_management_group" "security" {
  display_name               = "Security Management Group"
  parent_management_group_id = azurerm_management_group.root.id
}
