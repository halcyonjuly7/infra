module "haproxy" {
  source     = "../../modules/ansible_provisioned"
  providers = {
    proxmox = proxmox
  }
  ansible_core_network_configs             = var.haproxy_network_configs
  ansible_provisioned_playbook_path        = var.haproxy_playbook_path
  ansible_provisioned_roles_path           = var.haproxy_roles_path
  ansible_provisioned_ci_password          = var.haproxy_ci_password
  ansible_provisioned_cpu_cores            = var.haproxy_cpu_cores
  ansible_provisioned_disk_size            = var.haproxy_disk_size
  ansible_provisioned_ssh_private_key_path = var.haproxy_ssh_private_key_path
  ansible_provisioned_ssh_public_keys      = var.haproxy_ssh_public_keys
  ansible_provisioned_tags                 = var.haproxy_tags
  ansible_provisioned_target_node          = var.haproxy_target_node
  ansible_provisioned_template_source_id   = var.haproxy_template_source_id
  ansible_provisioned_vm_memory            = var.haproxy_vm_memory
  ansible_provisioned_vm_name              = var.haproxy_vm_name
  ansible_provisioned_dns_servers          = var.haproxy_dns_servers
  ansible_provisioned_extra_vars = ["-e @${path.module}/config/haproxy_vars.yaml"]
}