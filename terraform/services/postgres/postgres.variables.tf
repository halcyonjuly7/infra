variable "postgres_vm_name" {
  type        = string
  description = "The base name for the Proxmox VMs. Each VM will be named with this base followed by a unique index (e.g., 'vm-1', 'vm-2')."
}

variable "postgres_target_node" {
  type        = string
  description = "The Proxmox node where the VMs will be created."
}



variable "postgres_tags" {
  type        = list(string)
  description = "A list of tags to apply to the Proxmox VMs for organization and filtering purposes."
}


variable "postgres_template_source_id" {
  type        = number
  description = "ID of the VM template to use as the source for creating the Proxmox VMs. Each VM will be created by cloning this template."
}


variable "postgres_cpu_cores" {
  type        = number
  description = "The number of CPU cores for each Proxmox VM."
}


variable "postgres_cpu_type" {
  type        = string
  description = "The CPU type to use for the Proxmox VMs (e.g., 'host', 'qemu64')."
  default     = "host"
}

variable "postgres_vm_memory" {
  type        = number
  description = "The amount of RAM (in MB) for each Proxmox VM."
}


variable "postgres_disk_storage_pool" {
  type        = string
  description = "The Proxmox storage pool where the VM disks will be created."
  default     = "local-lvm"
}


variable "postgres_disk_size" {
  type        = string
  description = "The size of the disk for each Proxmox VM (e.g., '20G')."
}


variable "postgres_disk_interface" {
  type        = string
  description = "The disk interface type for the Proxmox VMs (e.g., 'scsi', 'virtio')."
  default     = "scsi"
}

variable "postgres_network_adapter_model" {
  type        = string
  description = "The model of the network adapter for the Proxmox VMs."
  default     = "virtio"
}

variable "postgres_network_bridge" {
  type        = string
  description = "The Proxmox network bridge to connect the VMs to."
  default     = "vmbr0"
}
#
#
# variable "postgres_network_ipv4_address" {
#   type        = string
#   description = "The IPv4 address to assign to the Proxmox VMs (optional). If not provided, DHCP will be used."
#   default     = "dhcp"
# }

variable "postgres_ci_user" {
  type        = string
  description = "The username for cloud-init configuration on the Proxmox VMs."
  default     = "ops"
}

variable "postgres_ci_password" {
  type        = string
  sensitive   = true
  description = "The password for cloud-init configuration on the Proxmox VMs."

}

variable "postgres_ssh_public_keys" {
  type        = list(string)
  description = "The SSH public keys to be added to the Proxmox VMs for authentication (optional)."
}

variable "postgres_full_clone" {
  type        = bool
  description = "Cloning proxmox"
  default     = false
}



variable "postgres_playbook_path" {
  type        = string
  description = "the a path of the ansible playbook"
}

variable "postgres_ssh_private_key_path" {
  type        = string
  description = "the path of the private ssh key"
}

variable "postgres_roles_path" {
  type        = string
  description = "path of the ansible roles"
}

variable "postgres_extra_vars" {
  type    = list(string)
  default = []
}



variable "postgres_gateway_ip" {
  type    = string
  default = "192.168.68.1"
}

variable "postgres_dns_servers" {
  type    = list(string)
  default = ["192.168.68.90"]
}

variable "postgres_dns_domain" {
  type    = string
  default = "homelab"
}


variable "postgres_network_configs" {
  type = list(object({
    bridge          = string
    mac_address     = optional(string)
    ipv4_address    = string
    model           = string
    ipv4_cidr = string
    gateway         = optional(string) # Only the management interface needs this
    vlan_id         = optional(number) # VLAN ID for the network interface
  }))
}

