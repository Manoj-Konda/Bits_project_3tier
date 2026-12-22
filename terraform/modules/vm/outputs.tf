output "vm_id" { value = azurerm_linux_virtual_machine.this.id }
output "public_ip" { value = azurerm_public_ip.this.ip_address }
output "identity_principal_id" { value = azurerm_linux_virtual_machine.this.identity[0].principal_id }
output "network_security_group_id" { value = azurerm_network_security_group.this.id }
