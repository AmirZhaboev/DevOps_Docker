# DevOps Docker

Учебный проект по Docker и контейнеризации, выполненный в рамках School 21.

В проекте реализована работа с готовыми Docker-образами, управление контейнерами, создание собственного образа, настройка мини веб-сервера на C + FastCGI, проверка безопасности контейнеров и работа с Docker Compose.

---

## Stack

- Docker
- Docker Compose
- Nginx
- FastCGI
- C
- Linux (Ubuntu)
- Dockle

---

## Project Goals

В рамках проекта были изучены:

- работа с готовыми Docker-образами
- управление контейнерами
- создание собственных Docker images
- настройка reverse proxy
- запуск FastCGI сервера
- анализ безопасности контейнеров
- оркестрация нескольких контейнеров через Docker Compose

---

# Part 1 — Ready Docker Image

Работа с официальным образом nginx:

- скачивание образа
- запуск контейнера
- просмотр запущенных контейнеров
- анализ образа
- проброс портов
- проверка работы через браузер

### Commands

```bash
docker pull nginx
docker run -d -p 80:80 nginx
docker ps
docker images
```

---

# Part 2 — Container Operations

Практика управления контейнерами:

- остановка контейнера
- перезапуск контейнера
- просмотр логов
- выполнение команд внутри контейнера
- экспорт/импорт контейнера

### Commands

```bash
docker stop container_id
docker start container_id
docker logs container_id
docker exec -it container_id bash
```

---

# Part 3 — Mini Web Server

Реализован простой веб-сервер на C.

Файл:

```bash
src/server/server.c
```

Сервер запускается через FastCGI и отдает HTML-страницу.

Также был настроен nginx для проксирования запросов к серверу.

---

# Part 4 — Custom Docker Image

Создан собственный Docker image:

```bash
src/Dockerfile
```

Образ:

- копирует сервер
- запускает FastCGI приложение
- поднимает nginx
- отдает страницу через браузер

### Build

```bash
docker build -t custom_server .
```

### Run

```bash
docker run -p 80:81 custom_server
```

---

# Part 5 — Dockle Security Scan

Проверка Docker image на безопасность с помощью :contentReference[oaicite:0]{index=0}.

Проверялось:

- наличие уязвимостей
- best practices
- потенциальные проблемы безопасности

### Example

```bash
dockle custom_server
```

---

# Part 6 — Docker Compose

Настроена работа нескольких контейнеров через :contentReference[oaicite:1]{index=1}.

Файл:

```bash
src/docker-compose.yml
```

Используется:

- nginx container
- application container
- внутренняя сеть между контейнерами

### Run

```bash
docker-compose up
```

или

```bash
docker compose up
```

---

## Project Structure

```bash
src/
├── Dockerfile
├── docker-compose.yml
├── nginx.conf
├── nginx_proxy_container/
├── server/
│   ├── server.c
│   ├── build.sh
│   └── nginx.conf
└── images/
```

---

## What I Learned

В рамках проекта прокачал:

- Docker fundamentals
- container lifecycle management
- custom Docker images
- Docker networking
- reverse proxy configuration
- FastCGI
- Docker Compose
- container security practices

---

## Clone Repository

```bash
git clone https://github.com/your_username/devops_docker.git
cd devops_docker
```
