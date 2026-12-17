###############################################################################
# Providers Configuration
# Configures Azure and Microsoft Entra ID providers
###############################################################################

data "azurerm_client_config" "current" {}

provider "azurerm" {
  features {
    key_vault {
      purge_soft_delete_on_destroy    = false
      recover_soft_deleted_key_vaults = true
    }
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }
  use_oidc = true
}

provider "azuread" {
  tenant_id = data.azurerm_client_config.current.tenant_id
  use_cli   = true
}
