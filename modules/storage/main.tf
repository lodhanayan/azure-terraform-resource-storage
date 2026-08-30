resource "azurerm_storage_account" "storage_block" {
  for_each                 = var.storage_accounts
  name                     = each.value.name
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type

  account_kind             = try(each.value.account_kind, "StorageV2")
  access_tier              = try(each.value.access_tier, "Hot")
  min_tls_version          = try(each.value.min_tls_version, "TLS1_2")
  allow_nested_items_to_be_public = try(each.value.allow_nested_items_to_be_public, false)

  tags = try(each.value.tags, {})
}
