


variable "jumpbox_ansible_playbook_path" {
  type        = string
  description = "the jumpbox playbook path"
}

variable "jumpbox_ansible_roles_path" {
  type        = string
  description = "the directory of the ansible role containing a jumpbox role"
}

variable "jumpbox_ssh_private_key_path" {
  type        = string
  description = "the private ssh key path"
}

variable "jumpbox_ssh_public_keys" {
  type        = list(string)
  description = "a list of public key paths"
}


variable "jumpbox_ci_password" {
  type        = string
  description = "the ci password"
}

variable "jumpbox_cpu_cores" {
  type        = number
  description = "the number of cpu cores"
}

variable "jumpbox_disk_size" {
  type        = number
  description = "the size of the disk"
}

variable "jumpbox_tags" {
  type        = list(string)
  description = "tags for the jumpbox vm"
}

variable "jumpbox_target_node" {
  type        = string
  description = "the node to launch jumpbox"
}



variable "jumpbox_vm_memory" {
  type        = string
  description = "the vm memory size for jumpbox"
}

variable "jumpbox_vm_name" {
  type        = string
  description = "name of the vm for jumpbox"
  default     = "jumpbox"
}

variable "jumpbox_full_clone" {
  type    = bool
  default = false
}



variable "jumpbox_gateway_ip" {
  type    = string
  default = "192.168.68.1"
}

variable "jumpbox_dns_servers" {
  type    = list(string)
  default = ["192.168.68.90"]
}

variable "jumpbox_dns_domain" {
  type    = string
  default = "homelab"
}

variable "jumpbox_network_configs" {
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


variable "proxmox_api_url" {
  type = string
}

variable "proxmox_api_token" {
  type = string
}


variable "jumpbox_template_source_id" {
  type = number
}

variable "jumpbox_ci_user" {
  type = string
}

variable "jumpbox_interface_index" {
  type = number
}
variable "jumpbox_extra_vars" {
  type = list(string)
}
