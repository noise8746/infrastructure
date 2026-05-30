variable "name" {
  description = "VM name"
  type        = string
}

variable "zone" {
  description = "Zone"
  type        = string
}

variable "platform_id" {
  description = "Platform ID"
  type        = string
  default     = "standard-v1"
}

variable "cores" {
  description = "CPU cores"
  type        = number
  default     = 2
}

variable "memory" {
  description = "RAM size"
  type        = number
  default     = 2
}

variable "preemptible" {
  description = "Use preemptible VM"
  type        = bool
  default     = false
}

variable "image_id" {
  description = "Image ID"
  type        = string
}

variable "disk_size" {
  description = "Disk size"
  type        = number
  default     = 10
}

variable "disk_type" {
  description = "Disk type"
  type        = string
  default     = "network-hdd"
}

variable "subnet_id" {
  description = "Subnet ID"
  type        = string
}

# Переменные для разных пользователей

variable "admin_password_hash" {
  description = "Hashed password for admin user"
  type        = string
  default     = ""
  sensitive   = true
}

variable "app_password_hash" {
  description = "Hashed password for app user"
  type        = string
  default     = ""
  sensitive   = true
}

variable "admin_user" {
  description = "System user for Ansible management"
  type        = string
  default     = "ansible"
}

variable "admin_ssh_key" {
  description = "SSH public key for admin user (Ansible)"
  type        = string
  sensitive   = true
  default     = ""  # если не задан, используем старый ssh_key
}

variable "app_user" {
  description = "Application user (for the specific service)"
  type        = string
  default     = ""
}

variable "app_user_ssh_key" {
  description = "SSH public key for application user"
  type        = string
  sensitive   = true
  default     = ""
}

variable "app_user_groups" {
  description = "Additional groups for application user"
  type        = list(string)
  default     = ["sudo"]
}

# Метки (labels)
variable "environment" {
  description = "Environment name (dev/staging/prod)"
  type        = string
  default     = "dev"
}

variable "service_name" {
  description = "Service name for labeling"
  type        = string
  default     = "unknown"
}
