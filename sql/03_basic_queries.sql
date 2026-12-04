-- 1. Get all customers.
SELECT *
FROM customers;

-- 2. Find customers from Berlin.
SELECT customer_id, full_name, email
FROM customers
WHERE city = 'Berlin';

-- 3. Get products that cost more than 20, sorted by price.
SELECT product_name, category, price
FROM products
WHERE price > 20
ORDER BY price DESC;

-- 4. List product categories without duplicates.
SELECT DISTINCT category
FROM products
ORDER BY category;

-- 5. Show the five most recent orders.
SELECT order_id, customer_id, order_date, status, total_amount
FROM orders
ORDER BY order_date DESC
LIMIT 5;

-- 6. Count orders by status.
SELECT status, COUNT(*) AS orders_count
FROM orders
GROUP BY status
ORDER BY orders_count DESC;

-- 7. Find statuses that have more than one order.
SELECT status, COUNT(*) AS orders_count
FROM orders
GROUP BY status
HAVING COUNT(*) > 1;

-- 8. Calculate the average product price.
SELECT ROUND(AVG(price), 2) AS average_product_price
FROM products;

-- 9. Calculate total revenue from non-cancelled orders.
SELECT SUM(total_amount) AS non_cancelled_total
FROM orders
WHERE status <> 'cancelled';
