output "vm_id" {
  description = "The IDs of the created Proxmox VMs."
  value       = module.forgejo_core.vm_id
}

output "vm_ip" {
  description = "The IP addresses of the created Proxmox VMs."
  value       = module.forgejo_core.vm_ip
}


output "all_ips" {
  value = module.forgejo_core.all_ips
}


output "vm_name" {
  value = module.forgejo_core.vm_name

}