-- ============================================================
-- Блок 1: Базовые SELECT, фильтрация, сортировка
-- Навыки: WHERE, AND/OR, LIKE, BETWEEN, ORDER BY, LIMIT
-- ============================================================

-- 1.1 Все товары дороже 10 000 руб. в наличии, отсортированные по цене
SELECT
    name,
    price,
    stock_quantity
FROM products
WHERE price > 10000
  AND stock_quantity > 0
ORDER BY price DESC;

-- 1.2 Пользователи, зарегистрированные в 2023 году
SELECT
    name,
    email,
    registration_date
FROM users
WHERE registration_date BETWEEN '2023-01-01' AND '2023-12-31'
ORDER BY registration_date;

-- 1.3 Заказы со статусом Delivered или Shipped
SELECT
    order_id,
    user_id,
    status,
    total_price,
    created_at
FROM orders
WHERE status IN ('Delivered', 'Shipped')
ORDER BY created_at DESC;

-- 1.4 Товары, в названии которых есть слово 'Apple'
SELECT
    name,
    price,
    description
FROM products
WHERE name LIKE '%Apple%';

-- 1.5 Топ-5 самых дорогих товаров
SELECT
    name,
    price
FROM products
ORDER BY price DESC
LIMIT 5;
