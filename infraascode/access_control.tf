resource "azurerm_role_assignment" "aks_admin_cluster_user" {
  scope                = module.aks_platform.aks_cluster_id
  role_definition_name = "Azure Kubernetes Service Cluster User Role"
  principal_id         = azuread_group.aks_admin.object_id
  principal_type       = "Group"
}

resource "azurerm_role_assignment" "aks_admin_cluster_admin" {
  scope                = module.aks_platform.aks_cluster_id
  role_definition_name = "Azure Kubernetes Service RBAC Cluster Admin"
  principal_id         = azuread_group.aks_admin.object_id
  principal_type       = "Group"
}

resource "azuread_group" "namespace_access" {
  for_each = local.namespace_access_groups

  display_name     = "${each.value.namespace}-${each.value.team}"
  description      = "${title(each.value.team)} access group for the ${each.value.namespace} AKS namespace."
  security_enabled = true
}

resource "azurerm_role_assignment" "namespace_cluster_user" {
  for_each = local.namespace_access_groups

  scope                = module.aks_platform.aks_cluster_id
  role_definition_name = "Azure Kubernetes Service Cluster User Role"
  principal_id         = azuread_group.namespace_access[each.key].object_id
  principal_type       = "Group"
}

resource "azurerm_role_assignment" "namespace_access" {
  for_each = local.namespace_access_groups

  scope                = "${module.aks_platform.aks_cluster_id}/namespaces/${each.value.namespace}"
  role_definition_name = each.value.aks_role
  principal_id         = azuread_group.namespace_access[each.key].object_id
  principal_type       = "Group"

  depends_on = [module.kubernetes_workloads]
}
