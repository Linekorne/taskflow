# API TaskFlow

Адрес сервера при локальном запуске: `http://127.0.0.1:5001`. Все ответы в формате JSON.

| Метод | Адрес | Назначение | Успешный статус |
|---|---|---|---|
| GET | /tasks | Список задач | 200 |
| GET | /tasks/&lt;id&gt; | Одна задача | 200 |
| POST | /tasks | Создать задачу | 201 |
| PUT | /tasks/&lt;id&gt; | Изменить задачу | 200 |
| DELETE | /tasks/&lt;id&gt; | Удалить задачу | 204 |
| POST | /projects | Создать проект | 201 |
| GET | /projects/&lt;id&gt;/tasks | Задачи проекта | 200 |
| POST | /tasks/&lt;id&gt;/comments | Добавить комментарий | 201 |
| GET | /tasks/&lt;id&gt;/comments | Комментарии задачи | 200 |
| POST | /auth/register | Регистрация | 201 |
| POST | /auth/login | Вход | 200 |

## Пример: создать задачу

```
POST /tasks
Content-Type: application/json

{"title": "Новая задача", "status": "open", "project_id": 1}
```

Ответ `201 Created`:

```json
{"id": 6, "title": "Новая задача", "status": "open", "project_id": 1}
```

## Ошибки

Ошибки тоже приходят в JSON, например `{"error": "task not found"}`.

| Статус | Когда |
|---|---|
| 400 | неверные данные (пустой title, неизвестный status) |
| 401 | неверный email или пароль при входе |
| 404 | задача или проект не найдены, неизвестный адрес |
| 409 | такой email или проект уже есть |
