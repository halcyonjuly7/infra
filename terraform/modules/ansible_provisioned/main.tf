
locals {
  ansible_extra_vars = join(" ", [
    for extra_var in var.ansible_provisioned_extra_vars : extra_var
  ])
  vm_ip = (var.ansible_core_network_configs[0].ipv4_address != null && var.ansible_core_network_configs[0].ipv4_address != "dhcp") ? var.ansible_core_network_configs[0].ipv4_address: module.ansible_provisioned_vm.all_ips[1][0]
}



module "ansible_provisioned_vm" {
  providers = {
    proxmox = proxmox
  }
  source                            = "../proxmox_vm"
  proxmox_ci_password               = var.ansible_provisioned_ci_password
  proxmox_tags                      = var.ansible_provisioned_tags
  proxmox_target_node               = var.ansible_provisioned_target_node
  proxmox_template_source_id        = var.ansible_provisioned_template_source_id
  proxmox_vm_name                   = var.ansible_provisioned_vm_name
  proxmox_ssh_public_keys           = var.ansible_provisioned_ssh_public_keys
  proxmox_disk_size                 = var.ansible_provisioned_disk_size
  proxmox_disk_storage_pool         = var.ansible_provisioned_disk_storage_pool
  proxmox_cpu_cores                 = var.ansible_provisioned_cpu_cores
  proxmox_vm_memory                 = var.ansible_provisioned_vm_memory
  proxmox_cpu_type                  = var.ansible_provisioned_cpu_type
  proxmox_disk_interface            = var.ansible_provisioned_disk_interface
  proxmox_full_clone                = var.ansible_provisioned_full_clone
  proxmox_dns_servers               = var.ansible_provisioned_dns_servers
  proxmox_core_network_configs      = var.ansible_core_network_configs
  proxmox_ci_user                   = var.ansible_provisioned_ci_user
}


resource "time_sleep" "wait_for_cloud_init" {
  depends_on      = [module.ansible_provisioned_vm]
  create_duration = "60s"
}


resource "null_resource" "ansible_run" {
  triggers = {
    vm_id         = module.ansible_provisioned_vm.vm_id
    playbook_hash = filemd5(var.ansible_provisioned_playbook_path)
  }

  provisioner "remote-exec" {
    connection {
      type        = "ssh"
      user        = var.ansible_provisioned_ci_user
      private_key = file(var.ansible_provisioned_ssh_private_key_path)
      host        = local.vm_ip
      timeout     = "5m"
      agent       = false
    }
    inline = [
      "echo 'Waiting for cloud-init to complete...'",
      "cloud-init status --wait",
      "echo 'Cloud-init done!'"
    ]
  }

  provisioner "local-exec" {
    command = <<EOT
      ansible-playbook -i '${local.vm_ip},' \
      --private-key ${var.ansible_provisioned_ssh_private_key_path} \
      ${local.ansible_extra_vars} \
      -u ${var.ansible_provisioned_ci_user} \
      ${var.ansible_provisioned_playbook_path}
    EOT

    environment = {
      ANSIBLE_HOST_KEY_CHECKING = "False"
      ANSIBLE_ROLES_PATH        = var.ansible_provisioned_roles_path
    }
  }

}


