# infrastructure

folder: b1g4ok5u6n7f4cuijag5
subnet: e9bjj7fd2v8743n5v7ff
image: fd8498pb5smsd5ch4gid

## ID папки

`yc config get folder-id`
`yc resource-manager folder list`

## ID подсетки

`yc vpc subnet list --folder-id b1g4ok5u6n7f4cuijag5`

## ID облака

`yc config get cloud-id`

# Instanse

yc compute instance list | grep "std-ext-028-23"
yc compute instance get chapter5-lesson2-std-ext-028-23

## ID image

terraform show | grep image_id

## Команды Terraform

`terraform plan -var="yc_token=$(yc iam create-token)"`
`terraform apply -var="yc_token=$(yc iam create-token)"`
`terraform destroy -var="yc_token=$(yc iam create-token)"`

`terraform destroy -auto-approve`
`terraform validate`
`terraform plan`
`terraform apply -auto-approve`

# SSH

Во время terraform plan должно быть видно:

ssh-authorized-keys:

- ssh-ed25519 AAAA...

ls C:/Users/\*/.ssh/yandex_terraform/
yandex_terraform yandex_terraform.pub

cat C:/Users/\*/.ssh/yandex_terraform/yandex_terraform.pub

## Вход по SSH

https://developer.hashicorp.com/terraform/tutorials/provision/cloud-init

### Подключение

ssh ansible@$(terraform output -raw vm_nat_ip)
ssh ansible@<IP_address>
ssh -vvv -i C:/Users/\*/.ssh/id_rsa ansible@<IP_address>

### Вход по конфигу

`Host terraform
    HostName <IP_address>
    User ansible
    IdentityFile ~/.ssh/id_rsa
    IdentitiesOnly yes
   `

ssh terraform

### Войти на виртуалку по Serial Port

Когда невозможно подключиться по SSH, можно посмотреть процесс создания ВМ (и ошибки конечно)
`yc compute instance get-serial-port-output chapter5-lesson2-std-ext-028-23 --port 1`

# Сеть

Получить публичный IP
yc compute instance get chapter5-lesson2-std-ext-028-23 --format json | jq '.network_interfaces[0].nat_ip_address'

# Проверки

## Проверка пользователя

`ssh ansible@$(terraform output -raw vm_ip) "id ansible && groups ansible"`

## Проверка SSH доступа

`ssh ansible@$(terraform output -raw vm_ip) "echo 'SSH connection works perfectly!'"`

## Проверка sudo прав

`ssh ansible@$(terraform output -raw vm_ip) "sudo whoami"`

## Проверка CLoud-Init ошибок

`yc compute instance get-serial-port-output chapter5-lesson2-std-ext-028-23 --port 1 | grep -i "fail\|error"`

# Удаление ресурсов:

`terraform destroy -auto-approve`
