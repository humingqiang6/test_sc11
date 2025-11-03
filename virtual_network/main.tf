# Virtual Network module implementation

# Create a virtual network
resource "azurerm_virtual_network" "vnet" {
  name                = var.name
  address_space       = var.address_space
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = var.tags
}

# Create subnets within the virtual network
resource "azurerm_subnet" "subnets" {
  for_each = {
    for subnet in var.subnets :
    subnet.name => subnet
  }

  name                 = each.value.name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [each.value.address_prefix]
}

# Define variables for the module
variable "name" {
  description = "Name of the virtual network"
  type        = string
}

variable "address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
}

variable "location" {
  description = "Azure region for the resources"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group to deploy resources to"
  type        = string
}

variable "subnets" {
  description = "List of subnets to create within the virtual network"
  type        = list(object({
    name           = string
    address_prefix = string
  }))
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

# Define outputs
output "vnet_id" {
  description = "ID of the created virtual network"
  value       = azurerm_virtual_network.vnet.id
}

output "vnet_name" {
  description = "Name of the created virtual network"
  value       = azurerm_virtual_network.vnet.name
}

output "subnet_ids" {
  description = "IDs of the created subnets"
  value       = [for subnet in azurerm_subnet.subnets : subnet.id]
}

output "subnet_names" {
  description = "Names of the created subnets"
  value       = [for subnet in azurerm_subnet.subnets : subnet.name]
}