output "cluster_name" { value = azurerm_kubernetes_cluster.this.name }
output "cluster_id" { value = azurerm_kubernetes_cluster.this.id }
output "cluster_fqdn" { value = azurerm_kubernetes_cluster.this.fqdn }
output "identity_principal_id" { value = azurerm_kubernetes_cluster.this.identity[0].principal_id }
