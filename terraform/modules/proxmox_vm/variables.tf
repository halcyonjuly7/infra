variable "proxmox_vm_name" {
  type        = string
  description = "The base name for the Proxmox VMs. Each VM will be named with this base followed by a unique index (e.g., 'vm-1', 'vm-2')."
}

variable "proxmox_target_node" {
  type        = string
  description = "The Proxmox node where the VMs will be created."
}



variable "proxmox_tags" {
  type        = list(string)
  description = "A list of tags to apply to the Proxmox VMs for organization and filtering purposes."
}


variable "proxmox_template_source_id" {
  type        = number
  description = "The starting unique ID for the Proxmox VMs. Each VM will be assigned a unique ID incremented from this starting point."
}


variable "proxmox_cpu_cores" {
  type        = number
  description = "The number of CPU cores for each Proxmox VM."
}


variable "proxmox_cpu_type" {
  type        = string
  description = "The CPU type to use for the Proxmox VMs (e.g., 'host', 'qemu64')."
  default     = "host"
}

variable "proxmox_vm_memory" {
  type        = number
  description = "The amount of RAM (in MB) for each Proxmox VM."
}


variable "proxmox_disk_storage_pool" {
  type        = string
  description = "The Proxmox storage pool where the VM disks will be created."
  default     = "local-lvm"
}


variable "proxmox_disk_size" {
  type        = string
  description = "The size of the disk for each Proxmox VM (e.g., '20G')."
}


variable "proxmox_disk_interface" {
  type        = string
  description = "The disk interface type for the Proxmox VMs (e.g., 'scsi', 'virtio')."
  default     = "virtio"
}


variable "proxmox_ci_user" {
  type        = string
  description = "The username for cloud-init configuration on the Proxmox VMs."
}

variable "proxmox_ci_password" {
  type        = string
  sensitive   = true
  description = "The password for cloud-init configuration on the Proxmox VMs."

}

variable "proxmox_ssh_public_keys" {
  type        = list(string)
  description = "The SSH public keys to be added to the Proxmox VMs for authentication (optional)."
}

variable "proxmox_full_clone" {
  type        = bool
  description = "Cloning proxmox"
  default     = false
}




variable "proxmox_dns_servers" {
  type    = list(string)
  default = ["192.168.6.231"]
}


variable "proxmox_core_network_configs" {
  type = list(object({
    bridge       = string
    mac_address  = optional(string)
    ipv4_address = string
    model        = string
    ipv4_cidr    = string
    gateway      = optional(string) # Only the management interface needs this
    vlan_id      = optional(number) # VLAN ID for the network interface
  }))
}

