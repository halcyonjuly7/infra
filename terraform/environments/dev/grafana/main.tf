module "grafana" {
  source                                    = "../../../modules/ansible_provisioned"
  ansible_provisioned_playbook_path = var.grafana_ansible_playbook_path
  ansible_provisioned_roles_path    = var.grafana_ansible_roles_path
  ansible_provisioned_ci_password           = var.grafana_password
  ansible_provisioned_cpu_cores             = var.grafana_cpu_cores
  ansible_provisioned_disk_size             = var.grafana_disk_size
  ansible_provisioned_ssh_private_key_path  = var.grafana_ssh_private_key_path
  ansible_provisioned_ssh_public_keys       = var.grafana_ssh_public_keys
  ansible_provisioned_tags                  = var.grafana_tags
  ansible_provisioned_target_node           = var.grafana_target_node
  ansible_provisioned_template_source_id                 = var.grafana_vm_id
  ansible_provisioned_vm_memory             = var.grafana_vm_memory
  ansible_provisioned_vm_name               = var.grafana_vm_name
  ansible_provisioned_extra_vars            = var.grafana_extra_args
  ansible_provisioned_full_clone            = var.grafana_full_clone
}





