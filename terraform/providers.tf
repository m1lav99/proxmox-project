terraform {
  required_version = ">= 1.5.0"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.68.0"
    }
  }
}

provider "proxmox" {
  endpoint  = "https://10.12.68.42:8006/" # IP-адрес Proxmox в твоей сети
  api_token = var.proxmox_api_token
  insecure  = true # Игнорируем самоподписанный SSL-сертификат
}