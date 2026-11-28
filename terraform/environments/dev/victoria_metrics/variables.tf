variable "victoria_metrics_ansible_playbook_path" {
  type = string
}

variable "victoria_metrics_ansible_roles_path" {
  type = string
}

variable "victoria_metrics_password" {
  type = string
}

variable "victoria_metrics_cpu_cores" {
  type = number
}

variable "victoria_metrics_disk_size" {
  type = number
}

variable "victoria_metrics_ssh_private_key_path" {
  type = string
}

variable "victoria_metrics_ssh_public_keys" {
  type = list(string)
}

variable "victoria_metrics_tags" {
  type = list(string)
}

variable "victoria_metrics_target_node" {
  type = string
}

variable "victoria_metrics_vm_id" {
  type = number
}

variable "victoria_metrics_vm_memory" {
  type = number
}

variable "victoria_metrics_vm_name" {
  type = string
}

variable "victoria_metrics_full_clone" {
  type    = bool
  default = false
}
