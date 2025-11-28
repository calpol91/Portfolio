resource "azurerm_role_assignment" "kv_role_devslot" {
  scope                = azurerm_key_vault.CVKeyVault.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_linux_function_app_slot.FunctionDevSlot.identity[0].principal_id

  depends_on = [azurerm_linux_function_app_slot.FunctionDevSlot]
}

resource "azurerm_role_assignment" "function_storage_blob_contributor_devslot" {
  scope                = azurerm_storage_account.CVDBStorage.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_linux_function_app_slot.FunctionDevSlot.identity[0].principal_id

  depends_on = [azurerm_linux_function_app_slot.FunctionDevSlot]
}

resource "azurerm_role_assignment" "function_storage_file_contributor_devslot" {
  scope                = azurerm_storage_account.CVDBStorage.id
  role_definition_name = "Storage File Data SMB Share Contributor"
  principal_id         = azurerm_linux_function_app_slot.FunctionDevSlot.identity[0].principal_id

  depends_on = [azurerm_linux_function_app_slot.FunctionDevSlot]
}

resource "azurerm_role_assignment" "kv_role" {
  scope                = azurerm_key_vault.CVKeyVault.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_linux_function_app.CVFunction.identity[0].principal_id

  depends_on = [azurerm_linux_function_app.CVFunction]
}

resource "azurerm_role_assignment" "function_storage_blob_contributor_function" {
  scope                = azurerm_storage_account.CVDBStorage.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_linux_function_app.CVFunction.identity[0].principal_id

  depends_on = [azurerm_linux_function_app.CVFunction]
}

resource "azurerm_role_assignment" "function_storage_file_contributor_function" {
  scope                = azurerm_storage_account.CVDBStorage.id
  role_definition_name = "Storage File Data SMB Share Contributor"
  principal_id         = azurerm_linux_function_app.CVFunction.identity[0].principal_id

  depends_on = [azurerm_linux_function_app.CVFunction]
}