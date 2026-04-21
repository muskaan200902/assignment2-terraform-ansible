resource "azurerm_postgresql_flexible_server" "db" {
  name                = "${var.prefix}-pgflex"
  resource_group_name = var.resource_group_name
  location            = var.location

  administrator_login    = var.db_admin
  administrator_password = var.db_password

  version               = "13"
  sku_name              = "GP_Standard_D2s_v3"
  storage_mb            = 32768
  backup_retention_days = 7

  public_network_access_enabled = true

  tags = local.common_tags
}

resource "azurerm_postgresql_flexible_server_database" "appdb" {
  name      = "appdb"
  server_id = azurerm_postgresql_flexible_server.db.id
  collation = "en_US.utf8"
  charset   = "UTF8"
}
