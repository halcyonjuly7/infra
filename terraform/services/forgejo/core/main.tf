module "forgejo_core" {
  source                                   = "../../../modules/ansible_provisioned"
  ansible_provisioned_playbook_path        = var.forgejo_core_ansible_playbook_path
  ansible_provisioned_roles_path           = var.forgejo_core_ansible_roles_path
  ansible_provisioned_ssh_private_key_path = var.forgejo_core_ssh_private_key_path
  ansible_provisioned_ssh_public_keys      = var.forgejo_core_ssh_public_keys_path

  providers = {
    proxmox = proxmox
  }

  ansible_provisioned_ci_password        = var.forgejo_core_ci_password
  ansible_provisioned_cpu_cores          = var.forgejo_core_cpu_cores
  ansible_provisioned_disk_size          = var.forgejo_core_disk_size
  ansible_provisioned_tags               = var.forgejo_core_tags
  ansible_provisioned_target_node        = var.forgejo_core_target_node
  ansible_provisioned_template_source_id = var.forgejo_core_vm_id
  ansible_provisioned_vm_memory          = var.forgejo_core_vm_memory
  ansible_provisioned_vm_name            = var.forgejo_core_vm_name
  ansible_provisioned_full_clone         = false
  ansible_provisioned_extra_vars         = var.forgejo_core_ansible_extra_vars
  ansible_provisioned_dns_servers        = var.forgejo_core_dns_servers

  ansible_core_network_configs = var.forgejo_core_network_configs
  ansible_provisioned_ci_user  = var.forgejo_core_ci_user
}
