output "vm_id" {
  description = "The IDs of the created Proxmox VMs."
  value       = module.ansible_provisioned_vm.vm_id
}

output "vm_ip" {
  description = "The IP addresses of the created Proxmox VMs."
  value       = module.ansible_provisioned_vm.vm_ip
}


output "all_ips" {
  value = module.ansible_provisioned_vm.all_ips
}


output "vm_name" {
  value = module.ansible_provisioned_vm.vm_name

}
