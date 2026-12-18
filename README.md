# TaskFlow

## О проекте

TaskFlow это учебный менеджер задач с REST API на Flask. Проект сделан в рамках лабораторных работ по дисциплине «Информационные технологии в профессиональной деятельности».

## Возможности

- задачи: просмотр списка, создание, изменение и удаление;
- проекты: создание проекта и просмотр его задач;
- комментарии к задачам;
- регистрация и вход пользователя, пароль хранится в виде bcrypt-хеша.

## Установка

```bash
git clone https://github.com/Linekorne/taskflow.git
cd taskflow
python3 -m venv venv
venv/bin/python -m pip install -r requirements.txt
```

В Windows (Git Bash) вместо `venv/bin/python` используйте `venv/Scripts/python.exe`.

## Запуск

```bash
venv/bin/python backend/seed.py   # учебные данные, один раз
venv/bin/python backend/app.py
```

Сервер запускается по адресу http://127.0.0.1:5001. Проверка: http://127.0.0.1:5001/tasks

## API

Список маршрутов с примерами: [docs/API.md](docs/API.md)

## CI

Проверка кода (compileall и flake8) запускается автоматически при push и pull request: [вкладка Actions](https://github.com/Linekorne/taskflow/actions)
