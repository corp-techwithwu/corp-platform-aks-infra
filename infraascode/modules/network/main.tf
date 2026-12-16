###############################################################################
# Network Sub-Module
# Provisions the AKS node VNet and subnet using AVM
###############################################################################

module "virtual_network" {
  source  = "Azure/avm-res-network-virtualnetwork/azurerm"
  version = "~> 0.8.0"

  name                = var.vnet_name
  resource_group_name = var.resource_group_name
  location            = var.location
  address_space       = var.address_space

  subnets = {
    for subnet in var.subnets : subnet.name => {
      name             = subnet.name
      address_prefixes = subnet.address_prefixes
    }
  }

  tags = var.tags
}
