# Проверка
## Пингуем с Ansible хосты
### Проверить все хосты из инвентори
ansible all -i inventories/dev/hosts.yml -m ping

### Проверить конкретный хост
ansible redmine-01 -i inventories/dev/hosts.yml -m ping
ansible -i inventories/dev/hosts.yml redmine-01 -m ping

### Выполнить команду на хосте
ansible redmine-01 -i inventories/dev/hosts.yml -m shell -a "df -h"

# Проверка синтаксиса плейбуков
ansible-playbook playbooks/app.yml --syntax-check
ansible-playbook playbooks/redmine.yml --syntax-check

# Запуск плейбука Redmine
## Проверка (сухая проверка: без подключения к серверу)
ansible-playbook playbooks/redmine.yml --check

## Проверка (с подключением к ВМ)
ansible-playbook playbooks/redmine.yml --syntax-check

## Реальный запуск
ansible-playbook playbooks/redmine.yml

`
ansible-playbook -i inventories/dev/hosts.yml playbooks/main.yml --limit redmine-01
ansible-playbook -i inventories/dev/hosts.yml playbooks/redmine.yml
`
## проверка redmine
`
curl http://127.0.0.1:3000
curl http://89.169.151.233
`
## Проверка БД Postgres
Два уровня проверки: контейнер и реальная работа БД.
```
sudo docker ps
sudo docker logs redmine-db --tail 50
```


