# Модуль сети (общий для всех ВМ)
module "network" {
  source        = "./modules/tf-yc-network"
  network_zones = [var.zone]
}

# ВМ для Redmine
module "redmine_vm" {
  source = "./modules/tf-yc-instance"

  name      = "redmine-vm"
  zone      = var.zone
  image_id  = var.image_id
  subnet_id = module.network.subnet_ids[var.zone]

  # Административный пользователь (для Ansible)
  admin_user    = "ansible"
  admin_ssh_key = var.ansible_ssh_key

  # Прикладной пользователь (для управления Redmine)
  app_user         = "redmine"
  app_user_ssh_key = var.redmine_user_ssh_key
  app_user_groups  = ["sudo", "docker"]

  # Временные пароли для входа
  admin_password_hash = "$6$WT7wVY4s8RMQlMwl$UN6T89rlDmsiuYDxZPXzzOoU0heR4oK4pf6Wxa9k4DnUdh3n1/UBDNG3t8bLH5G6teNxhMTDv2vcgzpVkWBBT/"
  app_password_hash   = "$6$WT7wVY4s8RMQlMwl$UN6T89rlDmsiuYDxZPXzzOoU0heR4oK4pf6Wxa9k4DnUdh3n1/UBDNG3t8bLH5G6teNxhMTDv2vcgzpVkWBBT/"

  cores     = 2
  memory    = 4
  disk_size = 20

  environment  = var.environment
  service_name = "redmine"
}

module "storage_vm" {
  source = "./modules/tf-yc-instance"

  name      = "storage-vm"
  zone      = var.zone
  image_id  = var.image_id
  subnet_id = module.network.subnet_ids[var.zone]

  admin_user    = "ansible"
  admin_ssh_key = var.ansible_ssh_key

  # app_user не задан → не создаётся

  # Временные пароли для входа
  admin_password_hash = "$6$WT7wVY4s8RMQlMwl$UN6T89rlDmsiuYDxZPXzzOoU0heR4oK4pf6Wxa9k4DnUdh3n1/UBDNG3t8bLH5G6teNxhMTDv2vcgzpVkWBBT/"

  cores     = 2
  memory    = 2
  disk_size = 20

  environment  = var.environment
  service_name = "storage"
}
