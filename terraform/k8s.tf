resource "proxmox_virtual_environment_vm" "k8s_master" {
  name      = "k8s-master"
  node_name = "m1lav-proxmox"
  vm_id     = 101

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

  network_device { bridge = "vmbr1" }

  initialization {
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
    user_account {
      username = "m1lav"
      keys     = [var.ssh_public_key]
    }
  }
}

resource "proxmox_virtual_environment_vm" "k8s_workers" {
  count     = 2
  name      = "k8s-worker-${count.index + 1}" # Будет: k8s-worker-1, k8s-worker-2
  node_name = "m1lav-proxmox"
  vm_id     = 102 + count.index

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

  network_device { bridge = "vmbr1" }

  initialization {
    ip_config {
      ipv4 {
        address = "dhcp" 
      }
    }
    user_account {
      username = "m1lav"
      keys     = [var.ssh_public_key]
    }
  }
}
