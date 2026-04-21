module "rgroup" {
  source              = "./modules/rgroup-7290"
  resource_group_name = var.resource_group_name
  location            = var.location
}

module "network" {
  source              = "./modules/network-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
}

module "common" {
  source              = "./modules/common-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
}

module "vmlinux" {
  source              = "./modules/vmlinux-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
  subnet_id           = module.network.subnet_id
  storage_account_uri = module.common.storage_account_primary_blob_endpoint
  admin_username      = var.admin_username
  public_key_path     = var.public_key_path
  vm_size             = var.vm_size
}

module "vmwindows" {
  source              = "./modules/vmwindows-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
  subnet_id           = module.network.subnet_id
  storage_account_uri = module.common.storage_account_primary_blob_endpoint
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  vm_size             = var.vm_size
}

module "datadisk" {
  source              = "./modules/datadisk-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
  linux_vm_ids        = module.vmlinux.linux_vm_ids
  windows_vm_id       = module.vmwindows.windows_vm_id
}

module "loadbalancer" {
  source              = "./modules/loadbalancer-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
  linux_nic_ids       = module.vmlinux.linux_nic_ids
}

module "database" {
  source              = "./modules/database-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
  db_admin            = var.db_admin
  db_password         = var.db_password
}

resource "null_resource" "run_ansible" {
  depends_on = [
    module.vmlinux,
    module.datadisk
  ]

  triggers = {
    linux_vm_ips = join(",", module.vmlinux.linux_public_ips)
  }

  provisioner "local-exec" {
    command = <<EOT
mkdir -p ansible/inventory

cat > ansible/inventory/hosts.ini <<EOF
[linux]
vm1 ansible_host=${module.vmlinux.linux_public_ips[0]} ansible_user=${var.admin_username}
vm2 ansible_host=${module.vmlinux.linux_public_ips[1]} ansible_user=${var.admin_username}
vm3 ansible_host=${module.vmlinux.linux_public_ips[2]} ansible_user=${var.admin_username}

[linux:vars]
ansible_ssh_private_key_file=${replace(var.public_key_path, ".pub", "")}
ansible_ssh_common_args='-o StrictHostKeyChecking=no'
EOF

ansible-playbook -i ansible/inventory/hosts.ini ansible/7290-playbook.yml
EOT
  }
}
