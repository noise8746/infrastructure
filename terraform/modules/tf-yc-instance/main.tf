resource "yandex_compute_instance" "vm" {

  name        = var.name
  zone        = var.zone
  platform_id = var.platform_id

  resources {
    cores  = var.cores
    memory = var.memory
  }

  scheduling_policy {
    preemptible = var.preemptible
  }

  boot_disk {
    initialize_params {
      image_id = var.image_id
      size     = var.disk_size
      type     = var.disk_type
    }
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = true
  }

  metadata = {
    user-data = templatefile("${path.module}/cloud-init.tpl", {
      admin_user        = var.admin_user
      admin_ssh_key     = var.admin_ssh_key
      admin_password_hash = var.admin_password_hash

      app_user          = var.app_user
      app_user_ssh_key  = var.app_user_ssh_key
      app_user_groups   = var.app_user_groups
      app_password_hash   = var.app_password_hash
    })
  }

  labels = {
    environment = var.environment
    service     = var.service_name
    managed_by  = "terraform"
  }

  lifecycle {
    create_before_destroy = true
  }
}
