output "subnet_id_for_instance_zone" {
  description = "Subnet ID that matches the instance zone"
  value       = module.network.subnet_ids[var.zone]
}

# IP-адреса ВМ
output "redmine_vm_ip" {
  description = "External IP of Redmine VM"
  value       = module.redmine_vm.nat_ip_address
}

output "storage_vm_ip" {
  description = "External IP of Storage VM"
  value       = module.storage_vm.nat_ip_address
}

# Команды для подключения (удобные подсказки)
output "ssh_to_redmine" {
  description = "SSH connection command for Redmine VM"
  value       = "ssh ansible@${module.redmine_vm.nat_ip_address}"
}

output "ssh_to_storage" {
  description = "SSH connection command for Storage VM"
  value       = "ssh ansible@${module.storage_vm.nat_ip_address}"
}

# Ansible инвентори (готовый для копирования)
output "ansible_inventory" {
  description = "Ansible inventory (copy to inventories/dev/hosts.yml)"
  value       = <<EOF
# Redmine VM
redmine-vm ansible_host=${module.redmine_vm.nat_ip_address} ansible_user=ansible

# Storage VM
storage-vm ansible_host=${module.storage_vm.nat_ip_address} ansible_user=ansible
EOF
}
