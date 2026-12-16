output "vnet_id" {
  description = "Resource ID of the provisioned Virtual Network."
  value       = module.virtual_network.resource_id
}

output "vnet_name" {
  description = "Name of the provisioned Virtual Network."
  value       = var.vnet_name
}

output "subnet_ids" {
  description = "Resource IDs of all configured subnets, keyed by their names."
  value = {
    for name, subnet in module.virtual_network.subnets : name => subnet.resource_id
  }
}

output "aks_subnet_id" {
  description = "Subnet ID of the configured subnet used by AKS nodes."
  value       = module.virtual_network.subnets[var.aks_subnet_name].resource_id
}
