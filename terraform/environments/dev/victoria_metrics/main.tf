module "victoria_metrics" {
  source                                    = "../../../modules/ansible_provisioned"
  ansible_provisioned_playbook_path = var.victoria_metrics_ansible_playbook_path
  ansible_provisioned_roles_path    = var.victoria_metrics_ansible_roles_path
  ansible_provisioned_ci_password           = var.victoria_metrics_password
  ansible_provisioned_cpu_cores             = var.victoria_metrics_cpu_cores
  ansible_provisioned_disk_size             = var.victoria_metrics_disk_size
  ansible_provisioned_ssh_private_key_path  = var.victoria_metrics_ssh_private_key_path
  ansible_provisioned_ssh_public_keys       = var.victoria_metrics_ssh_public_keys
  ansible_provisioned_tags                  = var.victoria_metrics_tags
  ansible_provisioned_target_node           = var.victoria_metrics_target_node
  ansible_provisioned_template_source_id                 = var.victoria_metrics_vm_id
  ansible_provisioned_vm_memory             = var.victoria_metrics_vm_memory
  ansible_provisioned_vm_name               = var.victoria_metrics_vm_name
  ansible_provisioned_full_clone = var.victoria_metrics_full_clone
}





