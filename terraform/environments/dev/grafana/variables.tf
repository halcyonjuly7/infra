variable "grafana_ansible_playbook_path" {
  type = string
}

variable "grafana_ansible_roles_path" {
  type = string
}

variable "grafana_password" {
  type = string
}

variable "grafana_cpu_cores" {
  type = number
}

variable "grafana_disk_size" {
  type = number
}

variable "grafana_ssh_private_key_path" {
  type = string
}

variable "grafana_ssh_public_keys" {
  type = list(string)
}

variable "grafana_tags" {
  type = list(string)
}

variable "grafana_target_node" {
  type = string
}

variable "grafana_vm_id" {
  type = number
}

variable "grafana_vm_memory" {
  type = number
}

variable "grafana_vm_name" {
  type = string
}

variable "grafana_full_clone" {
  type    = bool
  default = false
}

variable "grafana_extra_args" {
  type    = list(string)
  default = []
}
