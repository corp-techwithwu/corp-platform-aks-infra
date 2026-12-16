###############################################################################
# Shared resource group and identity foundation
###############################################################################

resource "random_id" "unique" {
  byte_length = 4
}

data "azuread_client_config" "current" {}

resource "azurerm_resource_group" "rg_bu_shared" {
  name     = var.resource_group_bu_shared_name
  location = var.location
  tags     = local.tags
}

resource "azuread_group" "aks_admin" {
  display_name     = "${var.aks_cluster_name}-aks-admins"
  description      = "AKS administrator group for ${var.aks_cluster_name}."
  security_enabled = true
  members          = [data.azuread_client_config.current.object_id]
}