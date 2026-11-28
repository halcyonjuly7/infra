output "vm_id" {
  description = "The IDs of the created Proxmox VMs."
  value       = proxmox_virtual_environment_vm.virtual_machine.vm_id
}

output "vm_ip" {
  description = "The IP addresses of the created Proxmox VMs."
  value       = proxmox_virtual_environment_vm.virtual_machine.ipv4_addresses
}

output "all_ips" {
  description = "All IP addresses of the created Proxmox VMs."
  value       = proxmox_virtual_environment_vm.virtual_machine.ipv4_addresses

}

output "vm_name" {
  value = proxmox_virtual_environment_vm.virtual_machine.name

}
