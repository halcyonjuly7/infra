build {
  sources = ["source.proxmox-iso.rocky"]
  provisioner "ansible" {
    playbook_file       = "../../../../ansible/site.yml"
    inventory_directory = "../../../../ansible/inventory"

    user = var.proxmox_ssh_username
    extra_arguments = [
      "-e", "@${var.ansible_target_roles}",
      "--tags", join(",", var.ansible_tags),
    ]
    ansible_env_vars = [
      "ANSIBLE_ROLES_PATH=${var.ansible_roles_path}",
      "ANSIBLE_PIPELINING=true",
      "ANSIBLE_SCP_IF_SSH=false",
      "ANSIBLE_SFTP_ENABLED=false"
    ]
  }

  provisioner "shell" {
    inline = var.proxmox_cleanup_commands
  }
}