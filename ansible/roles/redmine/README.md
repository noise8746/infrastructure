# Структура проекта

.
├── ansible.cfg
├── .gitignore
├── inventories
│   ├── dev
│   │   ├── group_vars
│   │   │   └── all.yml
│   │   └── hosts.yml
│   └── .gitkeep
├── playbooks
│   ├── main.yml
│   ├── redmine.yml          # ← плейбук для Redmine
│   └── ssh.yml
├── README.md
└── roles
    ├── nginx
    │   ...
    ├── redmine               # ← роль для Redmine
    │   ├── defaults
    │   │   └── main.yml
    │   ├── handlers
    │   │   └── main.yml
    │   ├── tasks
    │   │   └── main.yml
    │   ├── templates
    │   │   ├── docker-compose.yml.j2
    │   │   └── nginx-redmine.conf.j2
    │   └── vars
    │       └── main.yml
    └── ssh
        ...

# Создание роли
`
ansible-galaxy role init redmine --init-path roles/
`
# Установка коллекции community.docker (для модуля docker_compose_v2)
`
ansible-galaxy collection install -r requirements.yml
`
Проверка установки
`
ansible-galaxy collection list | grep docker
`