variable "yc_token" {
  description = "Yandex Cloud IAM Token"
  type        = string
  sensitive   = true
}

variable "cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "folder_id" {
  description = "Yandex Folder ID"
  type        = string
}

variable "zone" {
  description = "Default zone"
  type        = string
  default     = "ru-central1-a"
}

variable "image_id" {
  description = "Image ID for VM"
  type        = string
}

# SSH-ключи (разные для разных пользователей)
variable "ansible_ssh_key" {
  description = "Public SSH key for ansible user"
  type        = string
  sensitive   = true
}

variable "redmine_user_ssh_key" {
  description = "Public SSH key for redmine application user"
  type        = string
  sensitive   = true
  default     = "" # необязательный
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "redmine_domain_name" {
  description = "Domain name for Redmine"
  type        = string
}

variable "redmine_db_password" {
  description = "Database password for Redmine"
  type        = string
  sensitive   = true
}

variable "redmine_secret_key" {
  description = "Secret key for Redmine"
  type        = string
  sensitive   = true
}
