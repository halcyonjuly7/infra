source "proxmox-iso" "rocky" {
  qemu_agent = true
  # Proxmox API connection details
  proxmox_url              = var.proxmox_api_url
  username                 = var.proxmox_api_token_id
  token                    = var.proxmox_api_token_secret
  insecure_skip_tls_verify = true

  http_bind_address =  var.proxmox_http_bind_address
  http_port_min     = 8802
  http_port_max = 8802

  # VM Specs
  node     = var.proxmox_node
  vm_id    = var.proxmox_vm_id
  vm_name  = var.proxmox_vm_name
  cores    = var.proxmox_vm_cores
  memory   = var.proxmox_vm_memory
  cpu_type = "host" # Add this line

  # ISO details
  boot_iso {
    type         = var.proxmox_iso_type
    iso_file     = var.proxmox_iso_file
    unmount      = var.proxmox_iso_unmount
    iso_checksum = var.proxmox_iso_checksum
    index        = 2
  }

  boot = "order=virtio0;ide2"



  # Network adapter configuration
  network_adapters {
    model  = var.proxmox_network_adapter_model
    bridge = var.proxmox_network_bridge
  }


  # Disk configuration
  disks {
    disk_size    = var.proxmox_disk_size
    storage_pool = var.proxmox_disk_storage_pool
    type         = var.proxmox_disk_type
    discard      = var.proxmox_disk_discard
  }


  # SSH configuration
  ssh_username         = var.proxmox_ssh_username
  ssh_password         = var.proxmox_ssh_password
  ssh_private_key_file = var.proxmox_ssh_private_key_path
  ssh_timeout = var.proxmox_ssh_timeout


  # Unattended installation configuration
  http_directory = var.proxmox_http_directory
  boot_command   = var.proxmox_boot_command
}
