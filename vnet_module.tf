# Terraform module to deploy a Virtual Network

# Define the module
module "virtual_network" {
  source = "./virtual_network"

  # VNet configuration variables
  name                = var.vnet_name
  address_space       = var.address_space
  location            = var.location
  resource_group_name = var.resource_group_name

  # Subnets configuration
  subnets = var.subnets
}

# Define variables for the module
variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
  default     = "my-vnet"
}

variable "address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "location" {
  description = "Azure region for the resources"
  type        = string
  default     = "East US"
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
  default = [
    {
      name           = "subnet1"
      address_prefix = "10.0.1.0/24"
    },
    {
      name           = "subnet2"
      address_prefix = "10.0.2.0/24"
    }
  ]
}

# Define outputs
output "vnet_id" {
  description = "ID of the created virtual network"
  value       = module.virtual_network.vnet_id
}

output "vnet_name" {
  description = "Name of the created virtual network"
  value       = module.virtual_network.vnet_name
}

output "subnet_ids" {
  description = "IDs of the created subnets"
  value       = module.virtual_network.subnet_ids
}

# The actual module implementation would be in a subdirectory
# This is the main file that calls the module