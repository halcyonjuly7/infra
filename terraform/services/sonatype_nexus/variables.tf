variable "proxmox_api_token" {
  type        = string
  description = "the  proxmox api token"
}

variable "proxmox_api_url" {
  type        = string
  description = "the proxmox api url"
}

variable "nexus_password" {
  type        = string
  description = "the password for the ops user on nexus vm"
}

variable "nexus_cpu_cores" {
  type        = number
  description = "the amount of cores for the nexus vm"
}

variable "nexus_disk_size" {
  type        = number
  description = "the size of the disk for the nexus vm"
}


variable "nexus_ssh_public_keys" {
  type        = list(string)
  description = "the ssh public keys"
}

variable "nexus_tags" {
  type        = list(string)
  description = "the tags for the nexus VM"
}
variable "nexus_target_node" {
  type        = string
  description = "the node to deploy the nexus vm"
}

variable "nexus_vm_id" {
  type        = number
  description = "the id of the nexus vm"
}

variable "nexus_vm_memory" {
  description = "the nexus vm memory"
}

variable "nexus_vm_name" {
  description = "the name of the nexus vm"
}


variable "nexus_playbook_path" {
  type        = string
  description = "path of the nexus playbook"
}

variable "nexus_roles_path" {
  type        = string
  description = "path folder path of the nexus role"
}

variable "nexus_ssh_private_key_path" {
  type        = string
  description = "path of the ssh private key"
}

variable "nexus_full_clonse" {
  type = bool
  default = false
}

variable "nexus_network_ipv4_address" {
  type = string
  default = "dhcp"
}