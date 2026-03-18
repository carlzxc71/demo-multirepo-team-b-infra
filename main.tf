resource "azurerm_resource_group" "this" {
  name     = "rg-team-b-data-neu"
  location = "northeurope"

  tags = {
    team        = "team-b"
    environment = "production"
  }
}
