module "resource_group" {
  source = "../../modules/resource_group"
  rgs    = var.rgs
}

module "storage" {
  depends_on = [module.resource_group]
  source           = "../../modules/storage"
  storage_accounts  = var.storage_accounts
}
