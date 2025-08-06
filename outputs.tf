output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "vm_name" {
  description = "Name of the virtual machine"
  value       = var.vm_name
}

output "vm_id" {
  description = "ID of the virtual machine"
  value       = var.os_type == "Linux" ? azurerm_linux_virtual_machine.main[0].id : azurerm_windows_virtual_machine.main[0].id
}

output "private_ip_address" {
  description = "Private IP address of the VM"
  value       = azurerm_network_interface.main.private_ip_address
}

output "public_ip_address" {
  description = "Public IP address of the VM (if created)"
  value       = var.create_public_ip ? azurerm_public_ip.main[0].ip_address : null
}

output "ssh_connection_command" {
  description = "SSH connection command for Linux VM"
  value       = var.os_type == "Linux" && var.create_public_ip ? "ssh ${var.admin_username}@${azurerm_public_ip.main[0].ip_address}" : null
}

output "rdp_connection_info" {
  description = "RDP connection information for Windows VM"
  value = var.os_type == "Windows" && var.create_public_ip ? {
    ip_address = azurerm_public_ip.main[0].ip_address
    username   = var.admin_username
    port       = 3389
  } : null
}