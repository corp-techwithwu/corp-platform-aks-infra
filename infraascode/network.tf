module "network" {
  source = "./modules/network"

  location            = var.location
  resource_group_name = var.resource_group_bu_shared_name
  vnet_name           = local.vnet_name
  address_space       = var.vnet_address_space
  subnets             = var.subnets
  aks_subnet_name     = local.subnet_shared_name
  tags                = local.tags

  depends_on = [azurerm_resource_group.rg_bu_shared]
}
