resource "azurerm_resource_group" "this" {
  name     = "rg-team-b-data-neu"
  location = "northeurope"

  tags = {
    team        = "team-b"
    environment = "production"
  }
}

resource "random_password" "postgres_admin" {
  length  = 24
  special = true
}

module "postgres" {
  source = "git::https://github.com/carlzxc71/demo-multirepo-tf-module-postgres.git?ref=v1.0.1"

  name                = "psql-team-b-neu"
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location

  administrator_login    = "teambadmin"
  administrator_password = random_password.postgres_admin.result

  backup_retention_days        = 35
  geo_redundant_backup_enabled = true
}
