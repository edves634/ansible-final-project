# Ansible Project: Установка WordPress на Debian 12

## Описание проекта
Проект демонстрирует автоматизированную установку WordPress на Debian 12 с использованием Ansible. Вместо Vagrant и VirtualBox использован Docker из-за региональных ограничений, что обеспечивает аналогичную изолированную среду.

## Выполнение задания

### 1. Установка необходимого ПО
На управляющем узле установлены:
- **Ansible** - для автоматизации развертывания
- **Docker** - в качестве альтернативы Vagrant/VirtualBox для создания целевой среды
- **Python 3** - необходим для работы Ansible

### 2. Создание виртуальной машины (контейнера) Debian 12
Вместо Vagrant использован Docker контейнер с образом Debian 12:

```bash
# Запуск контейнера с Debian 12
docker run -d --name debian-ansible-target -p 8080:80 debian:12-slim sleep infinity

# Подготовка контейнера для управления Ansible
docker exec debian-ansible-target apt update
docker exec debian-ansible-target apt install -y python3 python3-apt
```

### 3. Подготовка инвентаря YAML
Создан файл `inventory.yml`:

```yaml
all:
  hosts:
    wordpress_server:
      ansive_host: debian-ansible-target
      ansible_connection: docker
      ansible_user: root
```

### 4. Создание сценария установки WordPress
Разработан playbook `install-wordpress.yml`, который выполняет:
- Установку LAMP-стека (Apache, MariaDB, PHP)
- Настройку базы данных для WordPress
- Загрузку и установку WordPress последней стабильной версии
- Настройку конфигурационных файлов

### 5. Запуск сценария
Playbook выполняется командой:

```bash
ansible-playbook -i inventory.yml install-wordpress.yml --extra-vars "@vars/wordpress.yml"
```

## Структура проекта

```
ansible-final-project/
├── inventory.yml                # Инвентарь Ansible
├── install-wordpress.yml        # Основной playbook
├── vars/wordpress.yml           # Переменные для настройки WordPress
├── templates/wp-config.php.j2   # Шаблон конфигурации WordPress
├── docker-compose.yml           # Конфигурация Docker Compose
├── Dockerfile                   # Docker образ
└── logs/ansible-execution.log   # Логи выполнения playbook
```

## Инструкция по запуску

### Шаг 1: Клонирование репозитория
```bash
git clone https://github.com/ваш-логин/ansible-final-project.git
cd ansible-final-project
```

### Шаг 2: Запуск целевого контейнера
```bash
docker run -d --name debian-ansible-target -p 8080:80 debian:12-slim sleep infinity
docker exec debian-ansible-target apt update
docker exec debian-ansible-target apt install -y python3 python3-apt
```

### Шаг 3: Запуск playbook
```bash
ansible-playbook -i inventory.yml install-wordpress.yml
```

### Шаг 4: Проверка установки
Откройте браузер и перейдите по адресу: http://localhost:8080

## Результаты выполнения
- WordPress успешно установлен и доступен по адресу http://localhost:8080
- Все компоненты LAMP-стека установлены и настроены
- Playbook выполняется без ошибок
- Проект размещен в Git-репозитории

## Решенные проблемы
1. **MySQL в Debian 12**: Использован MariaDB как совместимая замена
2. **Отсутствие systemd в контейнере**: Управление службами через shell-команды
3. **Конфигурация Apache**: Исправлена синтаксическая ошибка в конфигурационном файле

## Автор
[Ваше имя]

## Лицензия
MIT License
