variable "ansible_provisioned_vm_name" {
  type        = string
  description = "The base name for the Proxmox VMs. Each VM will be named with this base followed by a unique index (e.g., 'vm-1', 'vm-2')."
}

variable "ansible_provisioned_target_node" {
  type        = string
  description = "The Proxmox node where the VMs will be created."
}



variable "ansible_provisioned_tags" {
  type        = list(string)
  description = "A list of tags to apply to the Proxmox VMs for organization and filtering purposes."
}


variable "ansible_provisioned_template_source_id" {
  type        = number
  description = "The starting unique ID for the Proxmox VMs. Each VM will be assigned a unique ID incremented from this starting point."
}


variable "ansible_provisioned_cpu_cores" {
  type        = number
  description = "The number of CPU cores for each Proxmox VM."
}


variable "ansible_provisioned_cpu_type" {
  type        = string
  description = "The CPU type to use for the Proxmox VMs (e.g., 'host', 'qemu64')."
  default     = "host"
}

variable "ansible_provisioned_vm_memory" {
  type        = number
  description = "The amount of RAM (in MB) for each Proxmox VM."
}


variable "ansible_provisioned_disk_storage_pool" {
  type        = string
  description = "The Proxmox storage pool where the VM disks will be created."
  default     = "local-lvm"
}


variable "ansible_provisioned_disk_size" {
  type        = string
  description = "The size of the disk for each Proxmox VM (e.g., '20G')."
}


variable "ansible_provisioned_disk_interface" {
  type        = string
  description = "The disk interface type for the Proxmox VMs (e.g., 'scsi', 'virtio')."
  default     = "virtio"
}





variable "ansible_provisioned_ci_user" {
  type        = string
  description = "The username for cloud-init configuration on the Proxmox VMs."
  default     = "ops"
}

variable "ansible_provisioned_ci_password" {
  type        = string
  sensitive   = true
  description = "The password for cloud-init configuration on the Proxmox VMs."

}

variable "ansible_provisioned_ssh_public_keys" {
  type        = list(string)
  description = "The SSH public keys to be added to the Proxmox VMs for authentication (optional)."
}

variable "ansible_provisioned_full_clone" {
  type        = bool
  description = "Cloning proxmox"
  default     = false
}


variable "ansible_provisioned_playbook_path" {
  type        = string
  description = "the a path of the ansible playbook"
}

variable "ansible_provisioned_ssh_private_key_path" {
  type        = string
  description = "the path of the private ssh key"
}

variable "ansible_provisioned_roles_path" {
  type        = string
  description = "path of the ansible roles"
}

variable "ansible_provisioned_extra_vars" {
  type    = list(string)
  default = []
}


variable "ansible_provisioned_dns_servers" {
  type    = list(string)
  default = ["192.168.68.90"]
}



variable "ansible_core_network_configs" {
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


variable "ansible_provisioned_interface_index" {
  type    = number
  default = 1
}
