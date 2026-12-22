output "resource_group_name" {
  description = "Azure resource group"
  value       = azurerm_resource_group.this.name
}

output "vnet_id" {
  description = "Azure Virtual Network ID"
  value       = module.network.vnet_id
}

output "aks_subnet_id" {
  description = "AKS subnet ID"
  value       = module.network.aks_subnet_id
}

output "jump_subnet_id" {
  description = "Jump server subnet ID"
  value       = module.network.jump_subnet_id
}

output "cluster_name" {
  description = "AKS cluster name"
  value       = module.aks.cluster_name
}

output "cluster_id" {
  description = "AKS resource ID"
  value       = module.aks.cluster_id
}

output "cluster_fqdn" {
  description = "AKS API server FQDN"
  value       = module.aks.cluster_fqdn
}

output "kubeconfig_command" {
  description = "Command to retrieve AKS credentials"
  value       = "az aks get-credentials --resource-group ${azurerm_resource_group.this.name} --name ${module.aks.cluster_name}"
}

output "jump_server_public_ip" {
  description = "Public IP of the jump server"
  value       = var.create_jump_server ? module.jump_server[0].public_ip : null
}

output "jump_server_vm_id" {
  description = "Azure VM resource ID"
  value       = var.create_jump_server ? module.jump_server[0].vm_id : null
}

output "jump_server_ssh_command" {
  description = "SSH command for the jump server"
  value       = var.create_jump_server ? "ssh ${var.jump_server_admin_username}@${module.jump_server[0].public_ip}" : null
}
