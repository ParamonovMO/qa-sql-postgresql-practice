-- Sample data. The values are intentionally small and easy to inspect.

INSERT INTO customers (customer_id, full_name, email, city) VALUES
(1, 'Anna Smith', 'anna.smith@example.com', 'Berlin'),
(2, 'John Brown', 'john.brown@example.com', 'Hamburg'),
(3, 'Maria Garcia', 'maria.garcia@example.com', 'Munich'),
(4, 'David Wilson', 'david.wilson@example.com', 'Berlin'),
(5, 'Sofia Miller', 'sofia.miller@example.com', 'Cologne');

INSERT INTO products (product_id, product_name, category, price, in_stock) VALUES
(1, 'Wireless Mouse', 'Electronics', 25.90, 40),
(2, 'Keyboard', 'Electronics', 49.90, 25),
(3, 'Notebook', 'Stationery', 4.50, 100),
(4, 'Desk Lamp', 'Home', 32.00, 15),
(5, 'Water Bottle', 'Accessories', 12.00, 0),
(6, 'USB Cable', 'Electronics', 8.90, 60);

INSERT INTO orders (order_id, customer_id, order_date, status, total_amount) VALUES
(1, 1, '2026-01-10', 'delivered', 75.80),
(2, 2, '2026-01-12', 'shipped', 32.00),
(3, 1, '2026-02-02', 'processing', 18.00),
(4, 3, '2026-02-05', 'cancelled', 49.90),
(5, 4, '2026-02-10', 'new', 25.90);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 1, 25.90),
(2, 1, 2, 1, 49.90),
(3, 2, 4, 1, 32.00),
(4, 3, 3, 4, 4.50),
(5, 4, 2, 1, 49.90),
(6, 5, 1, 1, 25.90);

-- Keep identity sequences in sync after inserting explicit IDs.
SELECT setval(pg_get_serial_sequence('customers', 'customer_id'),
              (SELECT MAX(customer_id) FROM customers));
SELECT setval(pg_get_serial_sequence('products', 'product_id'),
              (SELECT MAX(product_id) FROM products));
SELECT setval(pg_get_serial_sequence('orders', 'order_id'),
              (SELECT MAX(order_id) FROM orders));
SELECT setval(pg_get_serial_sequence('order_items', 'order_item_id'),
              (SELECT MAX(order_item_id) FROM order_items));
