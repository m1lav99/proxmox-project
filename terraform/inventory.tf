resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/inventory.tftpl", {
    gitea_ip      = try(element([for ip in flatten(proxmox_virtual_environment_vm.gitea_server.ipv4_addresses) : ip if ip != "127.0.0.1"], 0), "10.12.68.57")
    monitoring_ip = try(element([for ip in flatten(proxmox_virtual_environment_vm.monitoring_server.ipv4_addresses) : ip if ip != "127.0.0.1"], 0), "PENDING")
    k8s_master_ip = try(element([for ip in flatten(proxmox_virtual_environment_vm.k8s_master.ipv4_addresses) : ip if ip != "127.0.0.1"], 0), "PENDING")
    k8s_workers_ips = [
      for worker in proxmox_virtual_environment_vm.k8s_workers : {
        name = worker.name
        ip   = try(element([for ip in flatten(worker.ipv4_addresses) : ip if ip != "127.0.0.1"], 0), "PENDING")
      }
    ]
  })

  filename = "${path.module}/../ansible/hosts.ini"
}