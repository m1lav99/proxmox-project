# Ресурс 1: Виртуальная машина под Gitea
resource "proxmox_virtual_environment_vm" "gitea_server" {
  name      = "gitea-srv"
  node_name = "m1lav-proxmox"
  vm_id     = 100

  clone {
    vm_id = 9000 # ID шаблона Cloud-Init Ubuntu 24.04
    full  = true
  }

  agent {
    enabled = true # Ожидаем IP от qemu-guest-agent
  }

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 4096
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 20
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    ip_config {
      ipv4 {
        address = "dhcp" # Динамический IP от твоего DHCP/роутера
      }
    }

    user_account {
      username = "m1lav"
      keys     = [var.ssh_public_key]
    }
  }
}

# Ресурс 2: Генерация инвентаря для Ansible
resource "local_file" "ansible_inventory" {
  content  = <<EOF
[gitea]
gitea-srv ansible_host=${proxmox_virtual_environment_vm.gitea_server.ipv4_addresses[1][0]}

[all:vars]
ansible_user=m1lav
ansible_ssh_private_key_file=~/.ssh/id_ed25519
ansible_ssh_common_args='-o StrictHostKeyChecking=no'
EOF
  filename = "${path.module}/../ansible/hosts.ini"
}

# Вывод IP-адреса в консоль
output "gitea_ip" {
  value = proxmox_virtual_environment_vm.gitea_server.ipv4_addresses[1][0]
}
