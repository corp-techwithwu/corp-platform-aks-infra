module "aks_platform" {
  source = "./modules/aks_platform"

  location                             = var.location
  resource_group_name                  = var.resource_group_bu_shared_name
  resource_group_id                    = azurerm_resource_group.rg_bu_shared.id
  acr_name                             = local.acr_name
  key_vault_name                       = local.aks_key_vault_name
  acr_sku                              = var.acr_sku
  aks_cluster_name                     = var.aks_cluster_name
  argocd_namespace                     = local.argocd_namespace
  argocd_server_service_type           = var.argocd_server_service_type
  admin_group_object_id                = azuread_group.aks_admin.object_id
  aks_dns_prefix                       = local.aks_dns_prefix
  aks_kubernetes_version               = var.aks_kubernetes_version
  aks_subnet_id                        = module.network.aks_subnet_id
  aks_system_node_count                = var.aks_system_node_count
  aks_system_node_auto_scaling_enabled = var.aks_system_node_auto_scaling_enabled
  aks_system_node_min_count            = var.aks_system_node_min_count
  aks_system_node_max_count            = var.aks_system_node_max_count
  aks_system_vm_size                   = var.aks_system_vm_size
  azure_monitor_workspace_id           = var.azure_monitor_workspace_id
  existing_log_analytics_workspace_id  = var.existing_log_analytics_workspace_id
  tags                                 = local.tags

  depends_on = [module.network, azurerm_resource_group.rg_bu_shared]
}
