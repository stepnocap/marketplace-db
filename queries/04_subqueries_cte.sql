-- ============================================================
-- Блок 4: Подзапросы и CTE (Common Table Expressions)
-- Навыки: WITH, подзапросы в WHERE и FROM, вложенные запросы
-- ============================================================

-- 4.1 Топ-3 самых продаваемых товара 
WITH product_sales AS (
    SELECT
        p.product_id,
        p.name,
        SUM(od.quantity) AS units_sold
    FROM products p
    JOIN order_details od ON od.product_id = p.product_id
    JOIN orders o         ON o.order_id    = od.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY p.product_id, p.name
)
SELECT
    name,
    units_sold
FROM product_sales
ORDER BY units_sold DESC
LIMIT 3;

-- 4.2 Пользователи, чья сумма заказов выше средней по всем пользователям 
SELECT
    u.name,
    SUM(o.total_price) AS user_total
FROM users u
JOIN orders o ON o.user_id = u.user_id
WHERE o.status = 'Delivered'
GROUP BY u.user_id, u.name
HAVING SUM(o.total_price) > (
    SELECT AVG(total_by_user)
    FROM (
        SELECT SUM(total_price) AS total_by_user
        FROM orders
        WHERE status = 'Delivered'
        GROUP BY user_id
    ) t
)
ORDER BY user_total DESC;

-- 4.3 Товары дороже средней цены в своей категории 
SELECT
    p.name,
    p.price,
    c.name AS category
FROM products p
JOIN categories c ON c.category_id = p.category_id
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category_id = p.category_id
)
ORDER BY c.name, p.price DESC;

-- 4.4 Самый популярный пункт выдачи 
WITH point_stats AS (
    SELECT
        pp.point_id,
        pp.address,
        pp.city,
        COUNT(o.order_id) AS orders_count
    FROM pick_up_points pp
    LEFT JOIN orders o ON o.point_id = pp.point_id
    GROUP BY pp.point_id, pp.address, pp.city
)
SELECT *
FROM point_stats
WHERE orders_count = (SELECT MAX(orders_count) FROM point_stats);

