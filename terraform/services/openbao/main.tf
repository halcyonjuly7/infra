module "openbao" {
  source                                   = "../../modules/ansible_provisioned"
  ansible_provisioned_playbook_path        = var.openbao_ansible_playbook_path
  ansible_provisioned_roles_path           = var.openbao_ansible_roles_path
  ansible_provisioned_ssh_private_key_path = var.openbao_ssh_private_key_path
  ansible_provisioned_ssh_public_keys      = var.openbao_ssh_public_keys_path

  providers = {
    proxmox = proxmox
  }

  ansible_provisioned_ci_password        = var.openbao_ci_password
  ansible_provisioned_cpu_cores          = var.openbao_cpu_cores
  ansible_provisioned_disk_size          = var.openbao_disk_size
  ansible_provisioned_tags               = var.openbao_tags
  ansible_provisioned_target_node        = var.openbao_target_node
  ansible_provisioned_template_source_id = var.openbao_vm_id
  ansible_provisioned_vm_memory          = var.openbao_vm_memory
  ansible_provisioned_vm_name            = var.openbao_vm_name
  ansible_provisioned_full_clone         = false
  ansible_provisioned_extra_vars         = var.openbao_ansible_extra_vars
  ansible_provisioned_dns_servers        = var.openbao_dns_servers

  ansible_core_network_configs = var.openbao_network_configs
  ansible_provisioned_ci_user  = var.openbao_ci_user
}
