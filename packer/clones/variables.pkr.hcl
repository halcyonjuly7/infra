variable proxmox_clone_api_url {
  type = string
}

variable proxmox_clone_api_user {
  type = string
}

variable proxmox_clone_api_token {
  type = string
}

variable proxmox_clone_node {
  type = string
}


variable proxmox_clone_vm_name {
  type = string
}

variable proxmox_clone_vm_cores {
  type = number
}

variable proxmox_clone_vm_memory {
  type = number
}

variable proxmox_clone_disk_size {
  type = string
}

variable proxmox_clone_ssh_username {
  type = string
}

variable proxmox_clone_ssh_password {
  type = string
}


variable proxmox_clone_storage_pool {
  type    = string
  default = "local-lvm"
}

variable proxmox_clone_disk_type {
  type    = string
  default = "virtio"
}


variable proxmox_clone_template_description {
  type = string
}

variable proxmox_clone_full {
  type    = bool
  default = false
}

variable proxmox_clone_vm_template {
  type = string
}


variable proxmox_clone_ansible_roles_path {
  type = string
}

variable proxmox_clone_vm_id {
  type = string
}

variable proxmox_ansible_playbook_path {
  type = string
}


variable proxmox_cleanup_commands {
  type = list(string)
}

variable proxmox_ansible_env_vars {
  type = list(string)
}

variable proxmox_ansible_extra_vars {
  type = string
}