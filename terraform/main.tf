locals {
  common_tags = merge(var.tags, {
    Project     = var.project_name
    ManagedBy   = "terraform"
    Environment = "production"
  })
}

resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
  tags     = local.common_tags
}

module "network" {
  source = "./modules/vnet"

  name               = var.project_name
  resource_group_name = azurerm_resource_group.this.name
  location           = azurerm_resource_group.this.location
  address_space      = var.vnet_address_space
  aks_subnet_prefix  = var.aks_subnet_prefix
  jump_subnet_prefix = var.jump_subnet_prefix
  tags               = local.common_tags
}

module "aks" {
  source = "./modules/aks"

  name                = var.aks_name
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  kubernetes_version  = var.kubernetes_version
  node_vm_size        = var.node_vm_size
  node_count          = var.node_count
  node_min_count      = var.node_min_count
  node_max_count      = var.node_max_count
  subnet_id           = module.network.aks_subnet_id
  tags                = local.common_tags
}

module "jump_server" {
  source = "./modules/vm"
  count  = var.create_jump_server ? 1 : 0

  name                 = "${var.project_name}-jump-server"
  resource_group_name  = azurerm_resource_group.this.name
  location             = azurerm_resource_group.this.location
  subnet_id            = module.network.jump_subnet_id
  vm_size              = var.jump_server_vm_size
  admin_username       = var.jump_server_admin_username
  ssh_public_key       = var.jump_server_ssh_public_key
  allowed_ssh_cidrs    = var.jump_server_allowed_ssh_cidrs
  aks_name             = module.aks.cluster_name
  aks_resource_group   = azurerm_resource_group.this.name
  tags                 = local.common_tags
}

resource "azurerm_role_assignment" "jump_aks_user" {
  count = var.create_jump_server ? 1 : 0

  scope                = module.aks.cluster_id
  role_definition_name = "Azure Kubernetes Service Cluster User Role"
  principal_id         = module.jump_server[0].identity_principal_id
}


resource "azurerm_role_assignment" "jump_aks_admin" {
  count = var.create_jump_server ? 1 : 0

  scope                = module.aks.cluster_id
  role_definition_name = "Azure Kubernetes Service RBAC Cluster Admin"
  principal_id         = module.jump_server[0].identity_principal_id
}
