
variable "openbao_ansible_playbook_path" {
  type        = string
  description = "the forgejo playbook path"
}

variable "openbao_ansible_roles_path" {
  type        = string
  description = "the directory of the ansible role containing a forgejo role"
}

variable "openbao_ssh_private_key_path" {
  type        = string
  description = "the private ssh key path"
}

variable "openbao_ssh_public_keys_path" {
  type        = list(string)
  description = "a list of public key paths"
}


variable "openbao_ci_password" {
  type        = string
  description = "the ci password"
}

variable "openbao_cpu_cores" {
  type        = number
  description = "the number of cpu cores"
}

variable "openbao_disk_size" {
  type        = number
  description = "the size of the disk"
}

variable "openbao_tags" {
  type        = list(string)
  description = "tags for the forgejo vm"
}

variable "openbao_target_node" {
  type        = string
  description = "the node to launch forgejo"
}

variable "openbao_vm_id" {
  type        = string
  description = "the id of the vm to use for forgejo"
}


variable "openbao_vm_memory" {
  type        = string
  description = "the vm memory size for forgejo"
}

variable "openbao_vm_name" {
  type        = string
  description = "name of the vm for forgejo"
  default     = "forgejo"
}

variable "openbao_full_clone" {
  type    = bool
  default = false
}

variable "openbao_ansible_extra_vars" {
  type = list(string)
}

# variable "openbao_network_ipv4_address" {
#   type =  string
#   default = "dhcp"
# }
#
# variable "openbao_mac_address" {
#   type = string
# }

variable "openbao_gateway_ip" {
  type    = string
  default = "192.168.68.1"
}

variable "openbao_dns_servers" {
  type    = list(string)
  default = ["192.168.6.90"]
}

variable "openbao_dns_domain" {
  type    = string
  default = "homelab"
}

variable "openbao_network_configs" {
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
      mac_address  = "C2:63:10:23:3C:16" # Usually unique per NIC
      ipv4_address = "192.168.6.235"
      gateway      = null
      ipv4_cidr    = "192.168.6.235/24"
      model        = "virtio"

    },
    {
      bridge       = "vmbr1"             # 10Gb - Inter-VM
      mac_address  = "B6:04:05:EE:C1:FF" # Usually unique per NIC
      ipv4_address = "192.168.4.235"
      gateway      = null
      ipv4_cidr    = "192.168.4.235/24"
      model        = "virtio"

    }
  ]
}

variable "openbao_ci_user" {
  type        = string
  description = "the ci user for forgejo"
}
