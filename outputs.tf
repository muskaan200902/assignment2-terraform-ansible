output "resource_group_name" {
  value = module.rgroup.resource_group_name
}

output "vnet_name" {
  value = module.network.vnet_name
}

output "subnet_name" {
  value = module.network.subnet_name
}

output "log_analytics_workspace_name" {
  value = module.common.log_analytics_workspace_name
}

output "recovery_services_vault_name" {
  value = module.common.recovery_services_vault_name
}

output "storage_account_name" {
  value = module.common.storage_account_name
}

output "linux_avs_name" {
  value = module.vmlinux.linux_avs_name
}

output "linux_hostnames" {
  value = module.vmlinux.linux_hostnames
}

output "linux_fqdns" {
  value = module.vmlinux.linux_fqdns
}

output "linux_private_ips" {
  value = module.vmlinux.linux_private_ips
}

output "linux_public_ips" {
  value = module.vmlinux.linux_public_ips
}

output "windows_avs_name" {
  value = module.vmwindows.windows_avs_name
}

output "windows_hostname" {
  value = module.vmwindows.windows_hostname
}

output "windows_fqdn" {
  value = module.vmwindows.windows_fqdn
}

output "windows_private_ip" {
  value = module.vmwindows.windows_private_ip
}

output "windows_public_ip" {
  value = module.vmwindows.windows_public_ip
}

output "linux_disk_ids" {
  value = module.datadisk.linux_disk_ids
}

output "windows_disk_id" {
  value = module.datadisk.windows_disk_id
}

output "load_balancer_name" {
  value = module.loadbalancer.load_balancer_name
}


output "postgres_server_name" {
  value = module.database.postgres_server_name
}
