# Marketplace Database

Учебный проект — реляционная база данных маркетплейса на PostgreSQL.
Создан для демонстрации навыков работы с SQL: проектирование схемы, написание запросов.

---

## Схема базы данных

![DB Schema](schema.png)

> Схема создана на [dbdiagram.io](https://dbdiagram.io)

---

## Структура таблиц

| Таблица | Описание | Строк |
|---|---|---|
| `users` | Покупатели | 30 |
| `sellers` | Продавцы | 5 |
| `categories` | Категории и подкатегории товаров | 8 |
| `products` | Товары | 20 |
| `pick_up_points` | Пункты выдачи заказов | 5 |
| `orders` | Заказы | 40 |
| `order_details` | Состав заказов | 47 |

---

## Технологии

- PostgreSQL 15
- DBeaver — управление БД
- dbdiagram.io — проектирование схемы

---

## Структура проекта

```
marketplace-db/
├── schema.sql              — DDL: создание таблиц
├── seed_data.sql           — синтетические данные
├── schema.png              — диаграмма БД
└── queries/
    ├── 01_basic.sql        — SELECT, WHERE, ORDER BY
    ├── 02_aggregation.sql  — GROUP BY, HAVING, агрегатные функции
    ├── 03_joins.sql        — JOIN, LEFT JOIN, IS NULL
    └── 04_subqueries_cte.sql — подзапросы, CTE (WITH)
```

---

## Результаты запросов

### Блок 1 — Базовые SELECT, фильтрация, сортировка

1.1 Товары дороже 10 000 ₽ в наличии

![Товары дороже 10 000 ₽](screenshots/01_products_over_10k.png)

1.2 Пользователи, зарегистрированные в 2023 году

![Пользователи 2023](screenshots/02_users_2023.png)

1.3 Заказы со статусом Delivered или Shipped

![Delivered и Shipped заказы](screenshots/03_delivered_shipped.png)

1.4 Товары с Apple в названии

![Apple товары](screenshots/04_apple_products.png)

1.5 Топ-5 самых дорогих товаров

![Топ-5 дорогих товаров](screenshots/05_top5_expensive.png)

---

### Блок 2 — Агрегация (GROUP BY, HAVING, AVG, SUM)

2.1 Количество заказов по статусу

![Заказы по статусу](screenshots/06_orders_by_status.png)

2.2 Выручка по продавцам (только Delivered)

![Выручка по продавцам](screenshots/07_revenue_by_seller.png)

2.3 Продавцы с выручкой выше 50 000 ₽ (HAVING)

![Продавцы HAVING](screenshots/08_sellers_over_50k.png)

2.4 Средний чек и выручка по способу оплаты

![Средний чек по оплате](screenshots/09_avg_check_by_payment.png)

2.5 Количество товаров в подкатегориях

![Товары по подкатегориям](screenshots/10_products_by_subcategory.png)

---

### Блок 3 — JOIN (многотабличные запросы)

3.1 Детали всех заказов — 5-table JOIN

![Детали заказов](screenshots/11_order_full_details.png)

3.2 Товары с категорией и продавцом

![Товары с категорией и продавцом](screenshots/12_products_with_category_seller.png)

3.3 Продавцы без заказов (LEFT JOIN + IS NULL)

![Продавцы без заказов](screenshots/13_sellers_no_orders.png)

3.4 Пользователи без заказов

![Пользователи без заказов](screenshots/14_users_no_orders.png)

3.5 Иерархия категорий (self-JOIN)

![Иерархия категорий](screenshots/15_category_hierarchy.png)

---

### Блок 4 — Подзапросы и CTE (WITH)

4.1 Топ-3 самых продаваемых товара (CTE)

![Топ-3 товара](screenshots/16_top3_products.png)

4.2 Пользователи с суммой заказов выше средней (подзапрос)

![Пользователи выше среднего](screenshots/17_users_above_avg.png)

4.3 Товары дороже средней цены в своей категории

![Товары дороже средней](screenshots/18_products_above_cat_avg.png)

4.4 Самый популярный пункт выдачи

![Топ пункт выдачи](screenshots/19_top_pickup_point.png)

---

## Как запустить

1. Создайте базу данных в PostgreSQL
2. Выполните `schema.sql` — создаст все таблицы
3. Выполните `seed_data.sql` — заполнит таблицы данными
4. Откройте любой файл из папки `queries/` и выполните запросы
