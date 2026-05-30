# Архитектура

## 📁 Структура проекта

terraform/
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── modules/
│ ├── tf-yc-network/
│ │ ├── main.tf
│ │ ├── variables.tf
│ │ ├── outputs.tf
│ │ ├── versions.tf
│ │ └── README.md
│ └── tf-yc-instance/
│ ├── main.tf
│ ├── variables.tf
│ ├── outputs.tf
│ ├── versions.tf
│ ├── cloud-init.tpl
│ └── README.md

# Итоговая схема разделения переменных

Корневой variables.tf (глобальное)
├── yc_token
├── cloud_id
├── folder_id
├── zone
├── image_id
├── ansible_ssh_key
└── redmine_user_ssh_key

terraform.tfvars (конкретные значения)
├── yc_token = "..."
├── ansible_ssh_key = "ssh-rsa ..."
└── redmine_user_ssh_key = "ssh-rsa ..."

main.tf (вызов модулей)
├── module "redmine_vm" {
│     admin_user = "ansible"
│     app_user = "redmine_user"
│     app_user_ssh_key = var.redmine_user_ssh_key
│   }
└── module "storage_vm" {
      admin_user = "ansible"
      # app_user не задан → не создаётся
    }

Модуль variables.tf (описание параметров ВМ)
├── admin_user
├── admin_ssh_key
├── app_user
├── app_user_ssh_key
└── app_user_groups


## Root модуль:

- `provider.tf` - конфигурация провайдера Yandex Cloud
- `versions.tf` - версионирование Terraform и провайдера
- `variables.tf` - объявление входных переменных
- `outputs.tf` - вывод информации о созданных ресурсах
- `main.tf` - подключение и настройка дочерних модулей

## Модуль сети (tf-yc-network):

Модуль отвечает за создание сетевой инфраструктуры в Yandex Cloud. Он подключается к существующей VPC сети "default" и динамически создает map подсетей по зонам доступности для дальнейшего использования другими модулями.

- `versions.tf` - версионирование Terraform и провайдера Yandex Cloud
- `variables.tf` - объявление входной переменной network_zones (список зон для создания подсетей)
- `main.tf` - data sources для получения информации о существующей сети default и подсетях в указанных зонах
- `outputs.tf` - вывод map подсетей subnet_ids с привязкой к зонам доступности

## Модуль ВМ (tf-yc-instance):

Модуль отвечает за создание и конфигурацию виртуальной машины в Yandex Cloud. Он обеспечивает автоматическую настройку пользователя ansible через cloud-init, настройку SSH доступа и гибкую параметризацию вычислительных ресурсов.

- `versions.tf` - версионирование Terraform и провайдера Yandex Cloud
- `variables.tf` - объявление входных переменных (имя ВМ, зона, ресурсы, образ диска, подсеть, SSH ключ)
- `main.tf` - создание ресурса yandex_compute_instance с настройками cloud-init через шаблон cloud-init.tpl
- `outputs.tf` - вывод внутреннего (internal_ip_address) и внешнего (nat_ip_address) IP-адресов ВМ

cloud-init.tpl - шаблон cloud-init для создания пользователя ansible, группы ansible и настройки SSH аутентификации.

## 🔧 Технические детали:

- **Terraform версия**: >= 1.5.0
- **Провайдер**: yandex-cloud/yandex >= 0.87.0
- **ОС**: Ubuntu 22.04 LTS
- **Ресурсы ВМ**: 2 vCPU, 2 GB RAM, 10 GB HDD

# 🚀 Как использовать:

Создать файл `terraform.tfvars` с необходимыми переменными (пример в terraform.tfvars.exampl):

```hcl
yc_token  = "your-iam-token"
cloud_id  = "your-cloud-id"
folder_id = "your-folder-id"
image_id  = "your-image-id"
ssh_key   = "your-public-ssh-key"

Выполнить развертывание:
```
terraform init
terraform destroy -auto-approve
terraform validate
terraform plan
terraform apply -auto-approve
```
Подключиться к ВМ:

ssh ansible@$(terraform output -raw vm_ip)

Если токен закончился
bash

yc iam create-token
и вставить в файл с переменными terraform.tfvars
export TF_VAR_yc_token=$(yc iam create-token)

Terraform автоматически ищет переменные окружения с префиксом TF_VAR_
TF_VAR_yc_token → соответствует переменной yc_token в Terraform
```

# Замечания
Использование shell и command модулей в Ansible нарушают идемпотентность.

Было        	          Стало
shell с curl	          apt_key модуль для добавления GPG ключа
shell с bash -c	        apt_repository модуль для добавления репозитория
shell с apt install	    apt модуль для установки

# Если проблемы с SSH подключением...
## Создаем новую пару ключей для ansible
ssh-keygen -t ed25519 -f ~/.ssh/ansible_new -C "ansible-key"

## Смотрим публичный ключ
cat ~/.ssh/ansible_new.pub

## Копируем его в terraform.tfvars
###  заменим значение переменной ansible_ssh_key

## Примени изменения (пересоздаем ВМ с новым ключом)
terraform apply

## Подключаемся с новым ключом
ssh -i ~/.ssh/ansible_new ansible@<IP>

# Как сгенерировать на Linux хеш пароля
```
openssl passwd -6
```
Введи пароль: 123
Получаем: $6$....
