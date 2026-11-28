source "proxmox-clone" "app_image" {
  # 1. API Connection
  proxmox_url = var.proxmox_clone_api_url
  username    = var.proxmox_clone_api_user
  token       = var.proxmox_clone_api_token
  node        = var.proxmox_clone_node
  vm_id       = var.proxmox_clone_vm_id
  insecure_skip_tls_verify = true

  # 2. Dynamic Source (Your Base Template)
  clone_vm = var.proxmox_clone_vm_template
  vm_name = var.proxmox_clone_vm_name

  # 3. Hardware
  cores  = var.proxmox_clone_vm_cores
  memory = var.proxmox_clone_vm_memory
  disks {
    disk_size    = var.proxmox_clone_disk_size
    storage_pool = var.proxmox_clone_storage_pool
    type         = var.proxmox_clone_disk_type
  }

  cpu_type = "host" # Add this line


  # 4. Communication
  ssh_username           = var.proxmox_clone_ssh_username
  ssh_password           = var.proxmox_clone_ssh_password
  ssh_timeout            = "10m"
  ssh_handshake_attempts = 20


  network_adapters {
    model  = "virtio"
    bridge = "vmbr1"
  }

  boot = "order=virtio0"

  # 6. Housekeeping
  full_clone           = var.proxmox_clone_full
  template_description = var.proxmox_clone_template_description
}