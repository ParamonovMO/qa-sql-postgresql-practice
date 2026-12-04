-- QA DATA QUALITY CHECKS
-- For a clean dataset, each check below should return zero rows,
-- unless the comment says otherwise.

-- 1. Duplicate emails (the UNIQUE constraint should prevent these).
SELECT email, COUNT(*) AS duplicates_count
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;

-- 2. Orders with a missing customer reference.
-- The foreign key should prevent these.
SELECT o.*
FROM orders AS o
LEFT JOIN customers AS c
    ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;

-- 3. Order items with invalid quantity or unit price.
-- CHECK constraints should prevent these.
SELECT *
FROM order_items
WHERE quantity <= 0
   OR unit_price <= 0;

-- 4. Orders without any order items.
-- This query may return rows if empty orders are allowed by the business rules.
SELECT
    o.order_id,
    o.status
FROM orders AS o
LEFT JOIN order_items AS oi
    ON oi.order_id = o.order_id
WHERE oi.order_item_id IS NULL;

-- 5. Compare stored order total with the calculated total from order items.
-- Expected: zero rows (within a 0.01 currency tolerance).
SELECT
    o.order_id,
    o.total_amount AS stored_total,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS calculated_total
FROM orders AS o
LEFT JOIN order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY o.order_id, o.total_amount
HAVING ABS(o.total_amount - COALESCE(SUM(oi.quantity * oi.unit_price), 0)) > 0.01;

-- 6. Products with invalid price or stock values.
-- CHECK constraints should prevent these.
SELECT *
FROM products
WHERE price <= 0
   OR in_stock < 0;

-- 7. Products that have never been ordered.
-- This is an informational query, so rows may be expected.
SELECT
    p.product_id,
    p.product_name
FROM products AS p
LEFT JOIN order_items AS oi
    ON oi.product_id = p.product_id
WHERE oi.product_id IS NULL;
