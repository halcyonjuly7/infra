variable "kube_worker_vm_name" {
  type        = string
  description = "The base name for the Proxmox VMs. Each VM will be named with this base followed by a unique index (e.g., 'vm-1', 'vm-2')."
}

variable "kube_worker_target_node" {
  type        = string
  description = "The Proxmox node where the VMs will be created."
}



variable "kube_worker_tags" {
  type        = list(string)
  description = "A list of tags to apply to the Proxmox VMs for organization and filtering purposes."
}


variable "kube_worker_template_source_id" {
  type        = number
  description = "The starting unique ID for the Proxmox VMs. Each VM will be assigned a unique ID incremented from this starting point."
}


variable "kube_worker_cpu_cores" {
  type        = number
  description = "The number of CPU cores for each Proxmox VM."
}


variable "kube_worker_cpu_type" {
  type        = string
  description = "The CPU type to use for the Proxmox VMs (e.g., 'host', 'qemu64')."
  default     = "host"
}

variable "kube_worker_vm_memory" {
  type        = number
  description = "The amount of RAM (in MB) for each Proxmox VM."
}


variable "kube_worker_disk_storage_pool" {
  type        = string
  description = "The Proxmox storage pool where the VM disks will be created."
  default     = "local-lvm"
}


variable "kube_worker_disk_size" {
  type        = string
  description = "The size of the disk for each Proxmox VM (e.g., '20G')."
}


variable "kube_worker_disk_interface" {
  type        = string
  description = "The disk interface type for the Proxmox VMs (e.g., 'scsi', 'virtio')."
  default     = "scsi"
}

variable "kube_worker_network_adapter_model" {
  type        = string
  description = "The model of the network adapter for the Proxmox VMs."
  default     = "virtio"
}

variable "kube_worker_network_bridge" {
  type        = string
  description = "The Proxmox network bridge to connect the VMs to."
  default     = "vmbr0"
}
#
#
# variable "kube_worker_network_ipv4_address" {
#   type        = string
#   description = "The IPv4 address to assign to the Proxmox VMs (optional). If not provided, DHCP will be used."
#   default     = "dhcp"
# }

variable "kube_worker_ci_user" {
  type        = string
  description = "The username for cloud-init configuration on the Proxmox VMs."
  default     = "ops"
}

variable "kube_worker_ci_password" {
  type        = string
  sensitive   = true
  description = "The password for cloud-init configuration on the Proxmox VMs."

}

variable "kube_worker_ssh_public_keys" {
  type        = list(string)
  description = "The SSH public keys to be added to the Proxmox VMs for authentication (optional)."
}

variable "kube_worker_full_clone" {
  type        = bool
  description = "Cloning proxmox"
  default     = false
}


variable "kube_worker_playbook_path" {
  type        = string
  description = "the a path of the ansible playbook"
}

variable "kube_worker_ssh_private_key_path" {
  type        = string
  description = "the path of the private ssh key"
}

variable "kube_worker_roles_path" {
  type        = string
  description = "path of the ansible roles"
}

variable "kube_worker_extra_vars" {
  type    = list(string)
  default = []
}


# variable "kube_worker_mac_address" {
#   type    = string
#   default = null
# }

variable "kube_worker_gateway_ip" {
  type    = string
  default = "192.168.68.1"
}

variable "kube_worker_dns_servers" {
  type    = list(string)
  default = ["192.168.68.90"]
}

variable "kube_worker_dns_domain" {
  type    = string
  default = "homelab"
}

variable "kube_worker_count" {
  type        = number
  description = "The number of Proxmox VMs to create for the Kubernetes worker nodes."
  default     = 2
}


variable "kube_worker_network_configs" {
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

