module "jumpbox" {
  source                                   = "../modules/ansible_provisioned"
  ansible_provisioned_playbook_path        = var.jumpbox_ansible_playbook_path
  ansible_provisioned_roles_path           = var.jumpbox_ansible_roles_path
  ansible_provisioned_ssh_private_key_path = var.jumpbox_ssh_private_key_path
  ansible_provisioned_ssh_public_keys      = var.jumpbox_ssh_public_keys
  ansible_provisioned_ci_user              = var.jumpbox_ci_user
  ansible_provisioned_interface_index      = var.jumpbox_interface_index

  providers = {
    proxmox = proxmox
  }
  ansible_provisioned_ci_password = var.jumpbox_ci_password
  ansible_provisioned_cpu_cores   = var.jumpbox_cpu_cores
  ansible_provisioned_disk_size   = var.jumpbox_disk_size
  ansible_provisioned_tags        = var.jumpbox_tags
  ansible_provisioned_target_node = var.jumpbox_target_node
  ansible_provisioned_vm_memory   = var.jumpbox_vm_memory
  ansible_provisioned_vm_name     = var.jumpbox_vm_name
  ansible_provisioned_full_clone  = var.jumpbox_full_clone
  ansible_provisioned_dns_servers = var.jumpbox_dns_servers
  ansible_provisioned_extra_vars  = var.jumpbox_extra_vars

  ansible_core_network_configs           = var.jumpbox_network_configs
  ansible_provisioned_template_source_id = var.jumpbox_template_source_id
}


