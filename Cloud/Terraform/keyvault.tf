# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform"
resource "azurerm_key_vault" "CVKeyVault" {
  access_policy                   = []
  enable_rbac_authorization       = true
  enabled_for_deployment          = false
  enabled_for_disk_encryption     = false
  enabled_for_template_deployment = false
  location                        = "ukwest"
  name                            = "redacted"
  public_network_access_enabled   = true
  purge_protection_enabled        = false
  resource_group_name             = "redacted"
  sku_name                        = "standard"
  soft_delete_retention_days      = 7
  tags                            = {}
  tenant_id                       = "redacted"
  network_acls {
    bypass                     = "None"
    default_action             = "Allow"
    ip_rules                   = []
    virtual_network_subnet_ids = []
  }
}
