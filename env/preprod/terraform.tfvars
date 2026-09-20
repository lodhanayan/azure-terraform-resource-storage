rgs = {
  rgs1 = {
    name     = "rg-pipeline-dev-sin-001"
    location = "southindia"
  }
}

storage_accounts = {
  storage1 = {
    name                     = "stpipelinedevsin001"
    resource_group_name      = "rg-pipeline-dev-sin-001"
    location                 = "southindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    account_kind             = "StorageV2"
    access_tier              = "Hot"
  }
}
