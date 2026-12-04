-- 1. INNER JOIN: show orders with customer names.
SELECT
    o.order_id,
    c.full_name,
    o.order_date,
    o.status,
    o.total_amount
FROM orders AS o
INNER JOIN customers AS c
    ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- 2. JOIN three tables: show each order item with product details.
SELECT
    oi.order_id,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS line_total
FROM order_items AS oi
INNER JOIN products AS p
    ON p.product_id = oi.product_id
ORDER BY oi.order_id, p.product_name;

-- 3. LEFT JOIN: find customers who have never placed an order.
SELECT
    c.customer_id,
    c.full_name,
    c.email
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- 4. LEFT JOIN + aggregation: number of orders per customer,
-- including customers with zero orders.
SELECT
    c.customer_id,
    c.full_name,
    COUNT(o.order_id) AS orders_count
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY orders_count DESC, c.full_name;
