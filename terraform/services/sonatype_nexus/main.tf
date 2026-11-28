module "sonatype_nexus" {
  source                                    = "../../modules/ansible_provisioned"
  ansible_provisioned_ci_password           = var.nexus_password
  ansible_provisioned_cpu_cores             = var.nexus_cpu_cores
  ansible_provisioned_disk_size             = var.nexus_disk_size
  ansible_provisioned_ssh_public_keys       = var.nexus_ssh_public_keys
  ansible_provisioned_tags                  = var.nexus_tags
  ansible_provisioned_target_node           = var.nexus_target_node
  ansible_provisioned_template_source_id                 = var.nexus_vm_id
  ansible_provisioned_vm_memory             = var.nexus_vm_memory
  ansible_provisioned_vm_name               = var.nexus_vm_name
  ansible_provisioned_playbook_path = var.nexus_playbook_path
  ansible_provisioned_roles_path    = var.nexus_roles_path
  ansible_provisioned_ssh_private_key_path  = var.nexus_ssh_private_key_path
  proxmox_api_token                         = var.proxmox_api_token
  proxmox_api_url                           = var.proxmox_api_url
  ansible_provisioned_full_clone            = true
  ansible_provisioned_network_ipv4_address  = var.nexus_network_ipv4_address
}

