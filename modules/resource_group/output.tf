output "resource_group_names" {
  value = { for k, v in azurerm_resource_group.rg_block : k => v.name }
}
