
variable "dev_grafana_cpu_cores" {
  type = number
}

variable "dev_grafana_disk_size" {
  type = number
}

variable "dev_grafana_password" {
  type = string
}

variable "dev_grafana_public_ssh_keys_path" {
  type = list(string)
}

variable "dev_grafana_private_ssh_key_path" {
  type = string
}

variable "dev_grafana_tags" {
  type = list(string)
}

variable "dev_grafana_target_node" {
  type = string
}

variable "dev_grafana_vm_memory" {
  type = number
}


variable "dev_grafana_ansible_playbook_path" {
  type = string
}

variable "dev_grafana_ansible_roles_path" {
  type = string
}

variable "dev_grafana_vm_name" {
  type = string
}

variable "dev_grafana_worker_count" {
  type = number
}

variable "dev_grafana_vm_id" {
  type = number
}
