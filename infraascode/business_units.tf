module "corp_bu_eshop" {
  source = "./modules/corp-bu-eshop"

  location                            = var.location
  resource_group_name                 = var.resource_group_bu_eshop_name
  key_vault_name                      = local.key_vault_name
  sql_server_name                     = local.sql_server_name
  sql_database_name                   = local.sql_database_name
  sql_database_sku                    = var.sql_database_sku
  environment                         = var.environment
  aks_oidc_issuer_url                 = module.aks_platform.oidc_issuer_url
  kubernetes_namespace                = var.business_units["eshop"].namespace
  current_context_user_object_id      = data.azuread_client_config.current.object_id
  existing_log_analytics_workspace_id = var.existing_log_analytics_workspace_id
  tags                                = local.tags

  depends_on = [module.aks_platform, module.kubernetes_workloads]
}

module "corp_bu_supply" {
  source = "./modules/corp-bu-supply"

  location                            = var.location
  resource_group_name                 = var.resource_group_bu_supply_name
  key_vault_name                      = local.supply_key_vault_name
  environment                         = var.environment
  aks_oidc_issuer_url                 = module.aks_platform.oidc_issuer_url
  kubernetes_namespace                = var.business_units["supply"].namespace
  current_context_user_object_id      = data.azuread_client_config.current.object_id
  existing_log_analytics_workspace_id = var.existing_log_analytics_workspace_id
  tags                                = local.tags

  depends_on = [module.aks_platform, module.kubernetes_workloads]
}
