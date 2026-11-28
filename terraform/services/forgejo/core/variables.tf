
variable "forgejo_core_ansible_playbook_path" {
  type        = string
  description = "the forgejo playbook path"
}

variable "forgejo_core_ansible_roles_path" {
  type        = string
  description = "the directory of the ansible role containing a forgejo role"
}

variable "forgejo_core_ssh_private_key_path" {
  type        = string
  description = "the private ssh key path"
}

variable "forgejo_core_ssh_public_keys_path" {
  type        = list(string)
  description = "a list of public key paths"
}


variable "forgejo_core_ci_password" {
  type        = string
  description = "the ci password"
}

variable "forgejo_core_cpu_cores" {
  type        = number
  description = "the number of cpu cores"
}

variable "forgejo_core_disk_size" {
  type        = number
  description = "the size of the disk"
}

variable "forgejo_core_tags" {
  type        = list(string)
  description = "tags for the forgejo vm"
}

variable "forgejo_core_target_node" {
  type        = string
  description = "the node to launch forgejo"
}

variable "forgejo_core_vm_id" {
  type        = string
  description = "the id of the vm to use for forgejo"
}


variable "forgejo_core_vm_memory" {
  type        = string
  description = "the vm memory size for forgejo"
}

variable "forgejo_core_vm_name" {
  type        = string
  description = "name of the vm for forgejo"
  default     = "forgejo"
}

variable "forgejo_core_full_clone" {
  type    = bool
  default = false
}

variable "forgejo_core_ansible_extra_vars" {
  type = list(string)
}

# variable "forgejo_core_network_ipv4_address" {
#   type =  string
#   default = "dhcp"
# }
#
# variable "forgejo_core_mac_address" {
#   type = string
# }

variable "forgejo_core_gateway_ip" {
  type    = string
  default = "192.168.68.1"
}

variable "forgejo_core_dns_servers" {
  type    = list(string)
  default = ["192.168.68.90"]
}

variable "forgejo_core_dns_domain" {
  type    = string
  default = "homelab"
}

variable "forgejo_core_network_configs" {
  type = list(object({
    bridge       = string
    mac_address  = optional(string)
    ipv4_address = string
    ipv4_cidr    = string
    model        = string
    gateway      = optional(string) # Only the management interface needs this
  }))

  default = [
    {
      bridge       = "vmbr0"             # management - port
      mac_address  = "2d:f8:bc:db:ea:3a" # Usually unique per NIC
      ipv4_address = "192.168.6.234"
      gateway      = null
      ipv4_cidr    = "192.168.6.234/24"
      model        = "virtio"

    },
    {
      bridge       = "vmbr1"             # 10Gb - Inter-VM
      mac_address  = "56:99:98:91:17:79" # Usually unique per NIC
      ipv4_address = "192.168.4.234"
      gateway      = null
      ipv4_cidr    = "192.168.4.234/24"
      model        = "virtio"

    }
  ]
}

variable "forgejo_core_ci_user" {
  type        = string
  description = "the ci user for forgejo"
}
