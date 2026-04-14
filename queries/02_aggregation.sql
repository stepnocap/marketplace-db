-- ============================================================
-- Блок 2: Агрегация — COUNT, SUM, AVG, GROUP BY, HAVING
-- ============================================================

-- 2.1 Количество заказов по каждому статусу
SELECT
    status,
    COUNT(*) AS orders_count
FROM orders
GROUP BY status
ORDER BY orders_count DESC;

-- 2.2 Выручка по каждому продавцу (только доставленные заказы)
SELECT
    s.name                                        AS seller_name,
    COUNT(DISTINCT o.order_id)                    AS total_orders,
    SUM(od.quantity * od.price_at_purchase)       AS total_revenue
FROM sellers s
JOIN products p  ON p.seller_id  = s.seller_id
JOIN order_details od ON od.product_id = p.product_id
JOIN orders o    ON o.order_id   = od.order_id
WHERE o.status = 'Delivered'
GROUP BY s.seller_id, s.name
ORDER BY total_revenue DESC;

-- 2.3 Продавцы с суммой продаж выше 50 000 руб.
SELECT
    s.name                                  AS seller_name,
    SUM(od.quantity * od.price_at_purchase) AS total_revenue
FROM sellers s
JOIN products p       ON p.seller_id  = s.seller_id
JOIN order_details od ON od.product_id = p.product_id
JOIN orders o         ON o.order_id   = od.order_id
WHERE o.status = 'Delivered'
GROUP BY s.seller_id, s.name
HAVING SUM(od.quantity * od.price_at_purchase) > 50000
ORDER BY total_revenue DESC;

-- 2.4 Средний чек и количество заказов по способу оплаты
SELECT
    payment_method,
    COUNT(*)              AS orders_count,
    ROUND(AVG(total_price), 2) AS avg_order_value,
    SUM(total_price)      AS total_revenue
FROM orders
WHERE status != 'Cancelled'
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- 2.5 Количество товаров в каждой категории
SELECT
    c.name          AS category_name,
    COUNT(p.product_id) AS products_count
FROM categories c
LEFT JOIN products p ON p.category_id = c.category_id
WHERE c.parent_id IS NOT NULL   -- только подкатегории
GROUP BY c.category_id, c.name
ORDER BY products_count DESC;
