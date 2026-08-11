variable "proxmox_api_token" {
  type        = string
  description = "Формат: user@pve!token_id=secret-uuid"
  sensitive   = true
}

variable "ssh_public_key" {
  type        = string
  description = "Публичный SSH-ключ твоей локальной машины для Cloud-Init"
}
