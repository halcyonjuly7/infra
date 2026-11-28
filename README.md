# infra-practice

Homelab infrastructure on Proxmox, built with Packer (VM templates), OpenTofu (VM provisioning) and Ansible (configuration).

## Layout

| Path | Contents |
|---|---|
| `packer/base` | Rocky Linux base template built from an ISO |
| `packer/clones` | Service templates cloned from a base template |
| `terraform/box` | Jumphost VM |
| `terraform/services` | Forgejo, HAProxy, OpenBao, PostgreSQL and Sonatype Nexus |
| `terraform/environments` | Environment definitions, including the Kubernetes cluster |
| `terraform/modules` | Shared VM and provisioning modules |
| `ansible/roles` | Roles used by Packer, OpenTofu and the playbooks |
| `ansible/playbooks` | Playbooks run directly, such as the Argo CD and Forgejo setup |

## Requirements

- A Proxmox VE host and an API token
- [OpenTofu](https://opentofu.org) 1.11.6 or later
- Packer
- Ansible, with these collections:

```bash
ansible-galaxy collection install ansible.posix community.docker community.general community.postgresql kubernetes.core
```

## Configuration

Files holding secrets are ignored by git. Each has a `.example` template: copy it without the suffix and replace the placeholder values.

| Template | Used by |
|---|---|
| `ansible/secrets_vars.yml.example` | `ansible/site.yml` and the Argo CD and Forgejo playbooks |
| `terraform/**/terraform.tfvars.example` | OpenTofu |
| `packer/**/*.pkrvars.hcl.example` | Packer |
| `packer/base/os/rocky/config/http/ks.cfg.example` | Base image install (kickstart) |

```bash
cp ansible/secrets_vars.yml.example ansible/secrets_vars.yml
```

For `ks.cfg`, generate the password hash with `openssl passwd -6`. The password must match the one Packer uses to connect over SSH.

Also change the IP addresses, hostnames, node names, SSH keys and file paths in the variable files and `ansible/inventory` to match your environment.

Non-secret settings live in the `vars.yml` files next to each service. These are committed, so put new passwords and tokens in `ansible/secrets_vars.yml`. Services that use the same variable name share its value.

## Usage

Run each command from the directory shown, because the configuration uses relative paths.

### 1. Build the base template

```bash
cd packer/base/os/rocky
packer init .
packer build -var-file=base.pkrvars.hcl .
```

### 2. Build a service template

```bash
cd packer/clones
packer init .
packer build -var-file=services/postgres/postgres.pkrvars.hcl .
```

### 3. Provision a service

```bash
cd terraform/services/postgres
tofu init
tofu plan
tofu apply
```

### 4. Run a playbook

```bash
cd ansible
ansible-playbook -i inventory/dev.ini playbooks/configure-forgejo.yaml
```

## Keeping secrets out of git

Do not commit `*.tfvars`, `*.pkrvars.hcl`, `secrets_vars.yml`, `ks.cfg`, state files, private keys, tokens or OpenBao unseal keys. Check `git status` before committing, and scan with a tool such as [gitleaks](https://github.com/gitleaks/gitleaks) before pushing.
