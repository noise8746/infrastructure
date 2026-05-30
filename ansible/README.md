# Как пользоваться Ansible
Так как системный Ubuntu ansible игнорируется, используется отдельный ansible и pip
Каждый раз при заходе в проект выполняй:
```
cd ~/infrastructure/ansible
source venv/bin/activate
```

После этого
`
(venv) student@<IP>
`

## Для выхода из окружения
`
deactivate
`

# Создание нового venv на Python 3.11
```
deactivate                              // Выходим, если находимся в venv
rm -rf ~/infrastructure/ansible/venv    // Удаляем старый
cd ~/infrastructure/ansible
python3.11 -m venv venv                 // Создаем новый venv на Python 3.11
source venv/bin/activate                // Активируем
pip install --upgrade pip               // Обновляем pip
pip install "ansible>=9"                // Ставим современный Ansible
ansible --version                       // Проверяем: ansible [core 2.19.10] и ansible [core 2.19.10]
ansible-galaxy collection install -r requirements.yml --force   // Устанавливаем коллекции
ansible-galaxy collection list | grep docker    // Проверка
```

# Установка необходимых зависимостей
`
ansible-galaxy collection install -r requirements.yml --force
`
## Проверка:
`
ansible-galaxy collection list | grep docker
`
Должно быть: community.docker х.х.х

# Переезжаем на Линукс

## Работа в VSC на ВМ по SHH 
Установить расширение Remote-SSH
Добавить хост в VS Code
Ctrl+Shift+P -> Remote-SSH: Add New SSH Host -> ssh ubuntu@std-ext-028-23.praktikum-services.tech

Копирование ключа с Windows на Линукс (для доступа к целевой машине, где будем разворачивать все)
scp C:\Users\lmarc\.ssh\id_rsa student@std-ext-028-23.praktikum-services.tech:~/.ssh/

На Линуксе
chmod 600 ~/.ssh/id_rsa
chmod 700 ~/.ssh

# Gitlab
## Скопируйте приватный ключ c Windows на Линукс 
scp C:\Users\lmarc\.ssh\gitlab_praktikum\gitlab_praktikum student@std-ext-028-23.praktikum-services.tech:~\.ssh/gitlab_praktikum

## Скопируйте публичный ключ с Windows на Линукс
scp C:\Users\lmarc\.ssh\gitlab_praktikum\gitlab_praktikum.pub student@std-ext-028-23.praktikum-services.tech:~\.ssh\gitlab_praktikum.pub

chmod 600 ~/.ssh/gitlab_praktikum
chmod 644 ~/.ssh/gitlab_praktikum.pub 2>/dev/null || true

## Проверьте подключение
ssh -i ~/.ssh/gitlab_praktikum -T git@gitlab.praktikum-services.ru

# Создаем конфиг, чтобы не указывать путь к ключу

touch ~/.ssh/config

cat > ~/.ssh/config << 'EOF'
Host gitlab.praktikum-services.ru
    HostName gitlab.praktikum-services.ru
    User git
    IdentityFile ~/.ssh/gitlab_praktikum
    IdentitiesOnly yes
EOF
chmod 600 ~/.ssh/config

ssh -T git@gitlab.praktikum-services.ru

# Подключение к целевой машине
ssh ansible@111.88.250.159

# Архитектура
~/infrastructure/
├── .env                # креды
├── .env.example        # креды для примера
├── deploy.sh           # скрипт развертывания
├── terraform/
│   ├── main.tf
│   ├── outputs.tf
│   └── ...
└── ansible/
    ├── ansible.cfg
    ├── inventory.yml
    ├── playbook.yml
    └── roles/

# Ссылка на сайт
http://111.88.250.159/    

# Удаление ВМ 
cd terraform
terraform destroy -auto-approve
