resource "null_resource" "runner"{
    provisioner "local-exec" {
      command = <<EOT
        ansible-playbook -i '${var.target_ip},' \
        --private-key ${var.private_key_path} \
        -e @${var.vars_path} \
        -u ${var.user} \
         ${var.playbook_path}
      EOT

      environment = {
        ANSIBLE_HOST_KEY_CHECKING = "False"
        ANSIBLE_ROLES_PATH        = var.roles_path
      }

    }
}