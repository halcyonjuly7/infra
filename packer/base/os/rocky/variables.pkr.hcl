# Proxmox Node variable
variable "proxmox_node" {
  type        = string
  description = "The Proxmox node where the VM will be created."
}


# Proxmox API authentication variables
variable "proxmox_api_url" {
  type        = string
  description = "The URL of the Proxmox API endpoint."
}

variable "proxmox_api_token_id" {
  type        = string
  description = "The Proxmox API token ID."
}

variable "proxmox_api_token_secret" {
  type        = string
  description = "The Proxmox API token secret."
}


# VM specifications variables
variable "proxmox_vm_id" {
  type        = number
  description = "The unique ID for the Proxmox VM."
  default     = 9000
}

variable "proxmox_vm_name" {
  type        = string
  description = "The name of the Proxmox VM."
}

variable "proxmox_vm_cores" {
  type        = number
  description = "The number of CPU cores for the Proxmox VM."
  default     = 2
}

variable "proxmox_vm_memory" {
  type        = number
  description = "The amount of RAM (in MB) for the Proxmox VM."
  default     = 4058
}

# ISO details variables

variable "proxmox_iso_type" {
  type        = string
  description = "The type of ISO to use for the Proxmox VM (e.g., 'scsi', 'virtio')."
  default     = "scsi"
}


variable "proxmox_iso_file" {
  type        = string
  description = "The filename of the ISO image to use for the Proxmox VM."
}


variable "proxmox_iso_unmount" {
  type        = bool
  description = "Whether to unmount the ISO after installation (true or false)."
  default     = true
}

variable "proxmox_iso_checksum" {
  type        = string
  description = "The checksum of the ISO file for verification."
}

## Network adapter configuration variables
variable "proxmox_network_adapter_model" {
  type        = string
  description = "The model of the network adapter for the Proxmox VM."
  default     = "virtio"

}

variable "proxmox_network_bridge" {
  type        = string
  description = "The Proxmox network bridge to connect the VM to."
  default     = "vmbr0"
}


# Disk configuration variables
variable "proxmox_disk_size" {
  type        = string
  description = "The size of the disk for the Proxmox VM (e.g., '20G')."
}

variable "proxmox_disk_storage_pool" {
  type        = string
  description = "The Proxmox storage pool where the VM disk will be created."
}

variable "proxmox_disk_type" {
  type        = string
  description = "The type of disk to create for the Proxmox VM (e.g., 'scsi', 'virtio')."
}


variable "proxmox_disk_discard" {
  type        = bool
  description = "Whether to enable discard (TRIM) for the Proxmox VM disk (e.g., 'on', 'off')."
  default     = true
}


# SSH configuration variables
variable "proxmox_ssh_username" {
  type        = string
  description = "The SSH username for the Proxmox VM."
}

variable "proxmox_ssh_password" {
  type        = string
  description = "The SSH password for the Proxmox VM."
}

variable "proxmox_ssh_timeout" {
  type        = string
  description = "The SSH connection timeout for the Proxmox VM (e.g., '5m')."
  default     = "5m"
}

variable "proxmox_http_directory" {
  type        = string
  description = "The directory to serve files from for the Proxmox VM's unattended installation"
  default     = "http"
}

variable "proxmox_boot_command" {
  type = list(string)
}

variable "ansible_playbook_path" {
  type        = string
  description = "The file path to the Ansible playbook to be executed on the Pro"
}

variable "ansible_roles_path" {
  type        = string
  description = "The file path of the Ansible Roles"
}

variable "ansible_target_roles" {
  type = string
  description = "The role names to apply"
}

# variable "ansible_custom_vars" {
#   description = "extra variables to pass to the ansible"
#   default = {}
# }

variable "ansible_tags" {
  type = list(string)
  default = ["all"]
}

variable "proxmox_ssh_private_key_path" {
  type = string
}
variable "proxmox_cleanup_commands" {
  type = list(string)
}
variable "proxmox_vlan_id" {
  type        = number
  description = "The VLAN ID to assign to the Proxmox VM's network interface (optional)."
  default     = null
}

variable "proxmox_http_bind_address" {
  type        = string
  description = "the bind address for packer's built in http server"
}