resource "proxmox_virtual_environment_vm" "monitoring_server" {
  name      = "monitoring-srv"
  node_name = "m1lav-proxmox"
  vm_id     = 911

  clone {
    vm_id = 9000
    full  = true
  }

  agent { enabled = true }

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 4096
    floating  = 2048
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 20
  }

  network_device {
    bridge = "vmbr1"
    mac_address = "52:54:00:00:09:11"
  }

  initialization {
    ip_config {
      ipv4 { address = "dhcp" }
    }
    user_account {
      username = "m1lav"
      keys     = [var.ssh_public_key]
    }
  }
}