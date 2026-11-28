resource "proxmox_virtual_environment_vm" "virtual_machine" {
  name      = var.proxmox_vm_name
  node_name = var.proxmox_target_node
  tags      = var.proxmox_tags

  agent {
    enabled = true
    timeout = "5m"
  }


  cpu {
    cores = var.proxmox_cpu_cores
    type  = var.proxmox_cpu_type
  }

  memory {
    dedicated = var.proxmox_vm_memory
  }

  boot_order = ["virtio0"]
  disk {
    datastore_id = var.proxmox_disk_storage_pool
    size         = var.proxmox_disk_size
    interface    = "${var.proxmox_disk_interface}0"
    discard      = "on"
  }

  clone {
    vm_id = var.proxmox_template_source_id
    full  = var.proxmox_full_clone
  }

  # NIC 0 -> ens18
  dynamic "network_device" {
    for_each = var.proxmox_core_network_configs
    content {
      model       = network_device.value.model
      bridge      = network_device.value.bridge
      mac_address = network_device.value.mac_address
    }
  }


  initialization {
    datastore_id = var.proxmox_disk_storage_pool
    dynamic "ip_config" {
      for_each = var.proxmox_core_network_configs
      content {
        ipv4 {
          address = ip_config.value.ipv4_cidr
          gateway = ip_config.value.gateway
        }
      }
    }



    dns {
      servers = var.proxmox_dns_servers
    }

    user_account {
      username = var.proxmox_ci_user
      password = var.proxmox_ci_password
      keys     = [for key in var.proxmox_ssh_public_keys : trimspace(file(key))]
    }
  }
}
