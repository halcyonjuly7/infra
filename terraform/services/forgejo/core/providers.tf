terraform {
  required_version = ">= 1.11.6"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.104.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "3.2.4"
    }
  }
}


provider "proxmox" {
  endpoint  = var.proxmox_api_url
  api_token = var.proxmox_api_token
  insecure  = true

  ssh {
    agent    = true
    # username = "root" # Or your Proxmox host ssh user
  }
}
