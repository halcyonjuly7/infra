
locals {
  master_ip = (var.kube_master_network_configs[0].ipv4_address != null &&  var.kube_master_network_configs[0].ipv4_address != "dhcp") ? var.kube_master_network_configs[0].ipv4_address : module.kube_master.vm_ip[1][0]
}


module "kube_master" {
  source = "../../../modules/ansible_provisioned"
  providers = {
    proxmox = proxmox
  }
  ansible_core_network_configs             = var.kube_master_network_configs
  ansible_provisioned_playbook_path        = var.kube_master_playbook_path
  ansible_provisioned_roles_path           = var.kube_master_roles_path
  ansible_provisioned_ci_password          = var.kube_master_ci_password
  ansible_provisioned_cpu_cores            = var.kube_master_cpu_cores
  ansible_provisioned_disk_size            = var.kube_master_disk_size
  ansible_provisioned_ssh_private_key_path = var.kube_master_ssh_private_key_path
  ansible_provisioned_ssh_public_keys      = var.kube_master_ssh_public_keys
  ansible_provisioned_tags                 = var.kube_master_tags
  ansible_provisioned_target_node          = var.kube_master_target_node
  ansible_provisioned_template_source_id   = var.kube_master_template_source_id
  ansible_provisioned_vm_memory            = var.kube_master_vm_memory
  ansible_provisioned_vm_name              = var.kube_master_vm_name
  ansible_provisioned_dns_servers          = var.kube_master_dns_servers
  ansible_provisioned_extra_vars           = var.kube_master_extra_vars
}


module "haproxy" {
  source     = "../../../modules/ansible_provisioned"
  depends_on = [module.kube_master]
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
ansible_provisioned_extra_vars = concat(
  ["-e '{\"haproxy_k8s_masters\": [{\"name\": \"kube-master-1\", \"ip\": \"${local.master_ip}\"}]}'"],
  ["-e 'haproxy_k8s_frontend_port=6443'"],
  ["-e 'haproxy_k8s_backend_port=6443'"],
  ["-e @${path.module}/config/haproxy_vars.yml"]
)

}


module "kube_worker" {
  depends_on = [module.haproxy]
  count      = var.kube_worker_count
  providers = {
    proxmox = proxmox
  }
  source                                   = "../../../modules/ansible_provisioned"
  ansible_core_network_configs             = var.kube_worker_network_configs
  ansible_provisioned_playbook_path        = var.kube_worker_playbook_path
  ansible_provisioned_roles_path           = var.kube_worker_roles_path
  ansible_provisioned_ci_password          = var.kube_worker_ci_password
  ansible_provisioned_cpu_cores            = var.kube_worker_cpu_cores
  ansible_provisioned_disk_size            = var.kube_worker_disk_size
  ansible_provisioned_ssh_private_key_path = var.kube_worker_ssh_private_key_path
  ansible_provisioned_ssh_public_keys      = var.kube_worker_ssh_public_keys
  ansible_provisioned_tags                 = var.kube_worker_tags
  ansible_provisioned_target_node          = var.kube_worker_target_node
  ansible_provisioned_template_source_id   = var.kube_worker_template_source_id
  ansible_provisioned_vm_memory            = var.kube_worker_vm_memory
  ansible_provisioned_vm_name              = "${var.kube_worker_vm_name}-${count.index}"
  ansible_provisioned_dns_servers          = var.kube_worker_dns_servers
  ansible_provisioned_extra_vars           = var.kube_worker_extra_vars
}
