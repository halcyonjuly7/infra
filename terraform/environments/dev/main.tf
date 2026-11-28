
module "victoria_metrics" {
  source                                 = "./victoria_metrics"
  count                                  = var.dev_grafana_worker_count
  victoria_metrics_ansible_playbook_path = var.dev_victoria_metrics_ansible_playbook_path
  victoria_metrics_ansible_roles_path    = var.dev_victoria_metrics_ansible_roles_path
  victoria_metrics_cpu_cores             = var.dev_victoria_metrics_cpu_cores
  victoria_metrics_disk_size             = var.dev_victoria_metrics_disk_size
  victoria_metrics_password              = var.dev_victoria_metrics_password
  victoria_metrics_ssh_private_key_path  = var.dev_victoria_metrics_private_ssh_key_path
  victoria_metrics_ssh_public_keys       = var.dev_victoria_metrics_public_ssh_keys_path
  victoria_metrics_tags                  = var.dev_victoria_metrics_tags
  victoria_metrics_target_node           = var.dev_victoria_metrics_target_node
  victoria_metrics_vm_id                 = var.dev_victoria_metrics_vm_id
  victoria_metrics_vm_memory             = var.dev_victoria_metrics_vm_memory
  victoria_metrics_vm_name               = var.dev_victoria_metrics_vm_name
}

module "grafana" {
  source                        = "./grafana"
  count                         = var.dev_grafana_worker_count
  grafana_ansible_playbook_path = var.dev_grafana_ansible_playbook_path
  grafana_ansible_roles_path    = var.dev_argo_ansible_roles_path
  grafana_cpu_cores             = var.dev_grafana_cpu_cores
  grafana_disk_size             = var.dev_grafana_disk_size
  grafana_password              = var.dev_grafana_password
  grafana_ssh_private_key_path  = var.dev_grafana_private_ssh_key_path
  grafana_ssh_public_keys       = var.dev_grafana_public_ssh_keys_path
  grafana_tags                  = var.dev_grafana_tags
  grafana_target_node           = var.dev_grafana_target_node
  grafana_vm_id                 = var.dev_grafana_vm_id
  grafana_vm_memory             = var.dev_grafana_vm_memory
  grafana_vm_name               = var.dev_grafana_vm_name
  grafana_extra_args = [
    "-e victoria_metrics_server=${module.victoria_metrics[0].victoria_metrics_ip}"
  ]

}



module "kube_cluster" {
  source = "./kube_cluster"

  proxmox_api_token = var.proxmox_api_token
  proxmox_api_url   = var.proxmox_api_url


  kube_master_ansible_playbook_path = var.dev_master_ansible_playbook_path
  kube_master_ansible_roles_path    = var.dev_master_ansible_roles_path
  kube_master_cpu_cores             = var.dev_master_cpu_cores
  kube_master_disk_size             = var.dev_master_disk_size
  kube_master_password              = var.dev_master_password
  kube_master_private_ssh_key_path  = var.dev_master_private_ssh_key_path
  kube_master_public_ssh_keys_path  = var.dev_master_public_ssh_keys_path
  kube_master_tags                  = var.dev_master_tags
  kube_master_target_node           = var.dev_master_target_node
  kube_master_vm_memory             = var.dev_master_vm_memory
  kube_master_vm_name               = var.dev_master_vm_name


  kube_worker_ansible_playbook_path = var.dev_worker_ansible_playbook_path
  kube_worker_ansible_roles_path    = var.dev_worker_ansible_roles_path
  kube_worker_cpu_cores             = var.dev_worker_cpu_cores
  kube_worker_disk_size             = var.dev_worker_disk_size
  kube_worker_password              = var.dev_worker_password
  kube_worker_private_ssh_key_path  = var.dev_worker_private_ssh_key_path
  kube_worker_public_ssh_keys_path  = var.dev_worker_public_ssh_keys_path
  kube_worker_tags                  = var.dev_worker_tags
  kube_worker_target_node           = var.dev_worker_target_node
  kube_worker_vm_memory             = var.dev_worker_vm_memory
  kube_worker_vm_name               = var.dev_worker_vm_name
  kube_worker_count                 = var.dev_kube_worker_count

}

module "argo_cd" {
  source                     = "./argo_cd"
  argo_ansible_playbook_path = var.dev_argo_ansible_playbook_path
  argo_ansible_roles_path    = var.dev_argo_ansible_roles_path
  argo_private_key_path      = var.dev_argo_private_ssh_key_path
  argo_target                = module.kube_cluster.cluster_master_ip
  depends_on                 = [module.kube_cluster]
}



resource "null_resource" "otel" {
  depends_on = [module.victoria_metrics, module.grafana, module.kube_cluster] # Add this line
  for_each = {
    "victoria-metrics" = module.victoria_metrics[0].victoria_metrics_ip
    "grafana"          = module.grafana[0].grafana_ip
    "kube-master"      = module.kube_cluster.cluster_master_ip
    # If worker_ips is a list/tuple, we map them by index
    "worker-01" = module.kube_cluster.cluster_worker_ips[0]
    "worker-02" = module.kube_cluster.cluster_worker_ips[1]
  }

  provisioner "local-exec" {
    command = <<EOT
    ansible-playbook -i '${each.value},' \
      --private-key ${var.dev_otel_ssh_private_keys_path} \
      -e "victoria_metrics_server=${module.victoria_metrics[0].victoria_metrics_ip}" \
      -u ops \
      ${var.dev_otel_ansible_playbook}
    EOT

    environment = {
      ANSIBLE_HOST_KEY_CHECKING = "False"
      ANSIBLE_ROLES_PATH        = var.dev_otel_ansible_roles_path
      # ANSIBLE_PYTHON_INTERPRETER = var.ansible_provisioned_python_interpreter
    }
  }
}

resource "null_resource" "reboot_servers" {

  depends_on = [null_resource.otel]
  for_each = {
    "victoria-metrics" = module.victoria_metrics[0].victoria_metrics_ip
    "grafana"          = module.grafana[0].grafana_ip
    "kube-master"      = module.kube_cluster.cluster_master_ip
    # If worker_ips is a list/tuple, we map them by index
    "worker-01" = module.kube_cluster.cluster_worker_ips[0]
    "worker-02" = module.kube_cluster.cluster_worker_ips[1]
  }


  provisioner "local-exec" {
    command = <<EOT
      ansible-playbook -i '${each.value},' \
      --private-key ${var.dev_otel_ssh_private_keys_path} \
      -u ops \
      ${var.dev_reboot_playbook}
    EOT

    environment = {
      ANSIBLE_HOST_KEY_CHECKING = "False"
      ANSIBLE_ROLES_PATH        = var.dev_otel_ansible_roles_path
      # ANSIBLE_PYTHON_INTERPRETER = var.ansible_provisioned_python_interpreter
    }
  }


}

