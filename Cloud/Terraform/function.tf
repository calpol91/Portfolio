data "azurerm_key_vault_secret" "cosmos_key" {
  name         = "CosmosAccountKey"
  key_vault_id = azurerm_key_vault.CVKeyVault.id  # 👈 use the imported resource here
}



resource "azurerm_linux_function_app" "CVFunction" {
  app_settings = {
    APP_VERSION                     = "9ff0f7b"
    COSMOS_ACCOUNT_KEY              = "@Microsoft.KeyVault(SecretUri=redacted)"
    COSMOS_ACCOUNT_NAME             = "redacted"
    COSMOS_TABLE_NAME               = "VisitorCounter"
    ENABLE_ORYX_BUILD               = "1"
    SCM_DO_BUILD_DURING_DEPLOYMENT  = "1"
    WEBSITE_ENABLE_SYNC_UPDATE_SITE = "true"
  }
  builtin_logging_enabled                        = false
  client_certificate_enabled                     = false
  client_certificate_exclusion_paths             = null
  client_certificate_mode                        = "Required"
  content_share_force_disabled                   = false
  daily_memory_time_quota                        = 0
  enabled                                        = true
  ftp_publish_basic_authentication_enabled       = false
  functions_extension_version                    = "~4"
  https_only                                     = true
  location                                       = "ukwest"
  name                                           = "redacted"
  public_network_access_enabled                  = true
  resource_group_name                            = "redacted"
  service_plan_id                                = "redacted"
  storage_account_access_key                     = null # sensitive
  storage_account_name                           = "redacted"
  storage_key_vault_secret_id                    = null
  storage_uses_managed_identity                  = true
  tags                                           = {}
  virtual_network_backup_restore_enabled         = false
  virtual_network_subnet_id                      = null
  vnet_image_pull_enabled                        = false
  webdeploy_publish_basic_authentication_enabled = true
  zip_deploy_file                                = null
  identity {
    type         = "SystemAssigned"
  }
  site_config {
    always_on                                     = false
    api_definition_url                            = null
    api_management_api_id                         = null
    app_command_line                              = null
    app_scale_limit                               = 200
    application_insights_connection_string        = null # sensitive
    application_insights_key                      = null # sensitive
    container_registry_managed_identity_client_id = null
    container_registry_use_managed_identity       = false
    default_documents                             = ["Default.htm", "Default.html", "Default.asp", "index.htm", "index.html", "iisstart.htm", "default.aspx", "index.php", "hostingstart.html"]
    elastic_instance_minimum                      = 1
    ftps_state                                    = "FtpsOnly"
    http2_enabled                                 = false
    ip_restriction_default_action                 = null
    load_balancing_mode                           = "LeastRequests"
    managed_pipeline_mode                         = "Integrated"
    minimum_tls_version                           = "1.2"
    pre_warmed_instance_count                     = 0
    remote_debugging_enabled                      = false
    remote_debugging_version                      = "VS2022"
    runtime_scale_monitoring_enabled              = false
    scm_ip_restriction_default_action             = null
    scm_minimum_tls_version                       = "1.2"
    scm_use_main_ip_restriction                   = false
    use_32_bit_worker                             = false
    vnet_route_all_enabled                        = false
    websockets_enabled                            = false
    worker_count                                  = 1
    application_stack {
      python_version              = "3.12"
    }
    cors {
      allowed_origins     = ["https://cwcv.cswportfol.io", "https://portal.azure.com"]
      support_credentials = false
    }
  }
  
}

