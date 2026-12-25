data "http" "admin_ip" {
  url = "https://api.ipify.org"
}

resource "azurerm_resource_group" "rg" {
  name     = "rg-${var.name_prefix}-platform"
  location = var.location
  tags     = local.common_tags
}

module "network" {
  source              = "./modules/network"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  tags                = local.common_tags
  allowed_ip_ranges   = local.api_authorized_ip_ranges
  name_prefix         = var.name_prefix
  address_space       = var.address_space
  subnet_prefix       = var.subnet_prefix
}

module "aks" {
  source                   = "./modules/aks"
  location                 = var.location
  resource_group_name      = azurerm_resource_group.rg.name
  name_prefix              = var.name_prefix
  subnet_id                = module.network.subnet_id
  node_vm_size             = var.node_vm_size
  api_authorized_ip_ranges = local.api_authorized_ip_ranges
  tags                     = local.common_tags
}