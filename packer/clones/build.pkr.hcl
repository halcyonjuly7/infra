build {
  sources = ["source.proxmox-clone.app_image"]
  provisioner "ansible" {
    playbook_file = var.proxmox_ansible_playbook_path
    user          = var.proxmox_clone_ssh_username
    extra_arguments = [
      "-e", "@${var.proxmox_ansible_extra_vars}",
      "--become"
    ]

    ansible_env_vars = var.proxmox_ansible_env_vars
  }

  provisioner "shell" {
    inline = var.proxmox_cleanup_commands
  }
}