-- ============================================================
-- Блок 3: JOIN — связывание нескольких таблиц
-- ============================================================

-- 3.1 Детали всех заказов: кто купил, что купил, где получит
SELECT
    u.name                  AS customer,
    p.name                  AS product,
    od.quantity,
    od.price_at_purchase,
    o.status,
    pp.city                 AS pickup_city,
    pp.address              AS pickup_address
FROM orders o
JOIN users u              ON u.user_id    = o.user_id
JOIN order_details od     ON od.order_id  = o.order_id
JOIN products p           ON p.product_id = od.product_id
JOIN pick_up_points pp    ON pp.point_id  = o.point_id
ORDER BY o.created_at DESC;

-- 3.2 Товары с названием их категории и продавца
SELECT
    p.name          AS product_name,
    p.price,
    c.name          AS category,
    s.name          AS seller
FROM products p
JOIN categories c ON c.category_id = p.category_id
JOIN sellers s    ON s.seller_id   = p.seller_id
ORDER BY c.name, p.price DESC;

-- 3.3 Продавцы, у которых нет ни одного заказа 
SELECT
    s.seller_id,
    s.name
FROM sellers s
LEFT JOIN products p      ON p.seller_id  = s.seller_id
LEFT JOIN order_details od ON od.product_id = p.product_id
WHERE od.order_details_id IS NULL;

-- 3.4 Пользователи, которые ещё ни разу не делали заказ
SELECT
    u.user_id,
    u.name,
    u.email,
    u.registration_date
FROM users u
LEFT JOIN orders o ON o.user_id = u.user_id
WHERE o.order_id IS NULL
ORDER BY u.registration_date;

-- 3.5 Иерархия категорий: подкатегория + её родитель
SELECT
    child.name   AS subcategory,
    parent.name  AS parent_category
FROM categories child
JOIN categories parent ON parent.category_id = child.parent_id
ORDER BY parent.name, child.name;
