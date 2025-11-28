resource "azurerm_cosmosdb_account" "CVDatabase" {
  access_key_metadata_writes_enabled    = true
  analytical_storage_enabled            = false
  automatic_failover_enabled            = true
  burst_capacity_enabled                = false
  create_mode                           = null
  default_identity_type                 = "FirstPartyIdentity"
  free_tier_enabled                     = false
  ip_range_filter                       = []
  is_virtual_network_filter_enabled     = false
  key_vault_key_id                      = null
  kind                                  = "GlobalDocumentDB"
  local_authentication_disabled         = false
  location                              = "ukwest"
  managed_hsm_key_id                    = null
  minimal_tls_version                   = "Tls12"
  mongo_server_version                  = null
  multiple_write_locations_enabled      = false
  name                                  = "redacted"
  network_acl_bypass_for_azure_services = false
  network_acl_bypass_ids                = []
  offer_type                            = "Standard"
  partition_merge_enabled               = false
  public_network_access_enabled         = true
  resource_group_name                   = "redacted"
  tags = {
    defaultExperience       = "Azure Table"
    hidden-cosmos-mmspecial = ""
    hidden-workload-type    = "Learning"
  }
  analytical_storage {
    schema_type = "WellDefined"
  }
  backup {
    interval_in_minutes = 1440
    retention_in_hours  = 48
    storage_redundancy  = "Local"
    tier                = null
    type                = "Periodic"
  }
  capabilities {
    name = "EnableServerless"
  }
  capabilities {
    name = "EnableTable"
  }
  capacity {
    total_throughput_limit = 4000
  }
  consistency_policy {
    consistency_level       = "BoundedStaleness"
    max_interval_in_seconds = 86400
    max_staleness_prefix    = 1000000
  }
  geo_location {
    failover_priority = 0
    location          = "ukwest"
    zone_redundant    = false
  }
}