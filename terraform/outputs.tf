output "gitea_ip" {
  value = try(element([for ip in flatten(proxmox_virtual_environment_vm.gitea_server.ipv4_addresses) : ip if ip != "127.0.0.1"], 0), "10.12.68.57")
}

output "monitoring_ip" {
  value = try(element([for ip in flatten(proxmox_virtual_environment_vm.monitoring_server.ipv4_addresses) : ip if ip != "127.0.0.1"], 0), "PENDING")
}

output "k8s_master_ip" {
  value = try(element([for ip in flatten(proxmox_virtual_environment_vm.k8s_master.ipv4_addresses) : ip if ip != "127.0.0.1"], 0), "PENDING")
}

output "k8s_workers_ips" {
  value = [
    for worker in proxmox_virtual_environment_vm.k8s_workers :
    try(element([for ip in flatten(worker.ipv4_addresses) : ip if ip != "127.0.0.1"], 0), "PENDING")
  ]
}