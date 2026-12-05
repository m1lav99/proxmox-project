resource "proxmox_virtual_environment_vm" "gitea_server" {
  name      = "gitea-srv"
  node_name = "m1lav-proxmox"
  vm_id     = 100

  clone {
    vm_id = 9000
    full  = true
  }

  agent {
    enabled = true
  }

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
    bridge      = "vmbr1"
    mac_address = "bc:24:11:de:76:58"
  }

  initialization {
    ip_config {
      ipv4 {
        address = "192.168.100.94/24"
        gateway = "192.168.100.1"
      }
    }

    user_account {
      username = "m1lav"
      keys     = [var.ssh_public_key]
    }
  }
}
