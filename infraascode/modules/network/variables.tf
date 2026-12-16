variable "location" {
  description = "Azure region for the network infrastructure."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group hosting the Virtual Network."
  type        = string
}

variable "vnet_name" {
  description = "Name of the Virtual Network."
  type        = string
}

variable "address_space" {
  description = "Address space CIDRs for the Virtual Network."
  type        = list(string)
}

variable "subnets" {
  description = "Subnets to create in the Virtual Network."
  type = list(object({
    name             = string
    address_prefixes = list(string)
  }))

  validation {
    condition = (
      length(var.subnets) > 0 &&
      length(distinct([for subnet in var.subnets : subnet.name])) == length(var.subnets) &&
      alltrue([for subnet in var.subnets : length(subnet.address_prefixes) > 0])
    )
    error_message = "Configure at least one subnet with a unique name and one or more address prefixes."
  }
}

variable "aks_subnet_name" {
  description = "Name of the configured subnet used by AKS nodes."
  type        = string

  validation {
    condition     = contains([for subnet in var.subnets : subnet.name], var.aks_subnet_name)
    error_message = "aks_subnet_name must match the name of a configured subnet."
  }
}

variable "tags" {
  description = "Resource tags."
  type        = map(string)
  default     = {}
}
