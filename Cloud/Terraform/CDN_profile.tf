resource "azurerm_cdn_profile" "CVCDN" {
  location            = "global"
  name                = "redacted"
  resource_group_name = "redacted"
  sku                 = "Standard_Microsoft"
  tags                = {}
}