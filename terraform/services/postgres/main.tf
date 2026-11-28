module "postgres" {
  source     = "../../modules/ansible_provisioned"
  providers = {
    proxmox = proxmox
  }
  ansible_core_network_configs             = var.postgres_network_configs
  ansible_provisioned_playbook_path        = var.postgres_playbook_path
  ansible_provisioned_roles_path           = var.postgres_roles_path
  ansible_provisioned_ci_password          = var.postgres_ci_password
  ansible_provisioned_cpu_cores            = var.postgres_cpu_cores
  ansible_provisioned_disk_size            = var.postgres_disk_size
  ansible_provisioned_ssh_private_key_path = var.postgres_ssh_private_key_path
  ansible_provisioned_ssh_public_keys      = var.postgres_ssh_public_keys
  ansible_provisioned_tags                 = var.postgres_tags
  ansible_provisioned_target_node          = var.postgres_target_node
  ansible_provisioned_template_source_id   = var.postgres_template_source_id
  ansible_provisioned_vm_memory            = var.postgres_vm_memory
  ansible_provisioned_vm_name              = var.postgres_vm_name
  ansible_provisioned_dns_servers          = var.postgres_dns_servers
  ansible_provisioned_extra_vars = ["-e @${path.module}/config/postgres_vars.yaml"]
}