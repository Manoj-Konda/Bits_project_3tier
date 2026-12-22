output "vnet_id" { value = azurerm_virtual_network.this.id }
output "aks_subnet_id" { value = azurerm_subnet.aks.id }
output "jump_subnet_id" { value = azurerm_subnet.jump.id }
output "jump_nsg_id" { value = azurerm_network_security_group.jump.id }
output "nat_gateway_id" { value = azurerm_nat_gateway.this.id }
