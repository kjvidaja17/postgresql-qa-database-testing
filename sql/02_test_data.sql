
-- ============================================
-- QA DATABASE TESTING PROJECT
-- E-commerce Test Data
-- ============================================

BEGIN;

-- 1. Customers
INSERT INTO customers (full_name, email)
VALUES
    ('Alice Johnson', 'alice@example.com'),
    ('Ben Carter', 'ben@example.com'),
    ('Chloe Reyes', 'chloe@example.com'),
    ('Daniel Kim', 'daniel@example.com');

-- 2. Products
INSERT INTO products
    (sku, product_name, unit_price, stock_quantity)
VALUES
    ('KB-001', 'Mechanical Keyboard', 79.99, 25),
    ('MS-002', 'Wireless Mouse', 29.50, 40),
    ('MN-003', '27-inch Monitor', 229.99, 12),
    ('HD-004', 'USB-C Hub', 45.00, 18),
    ('ST-005', 'Laptop Stand', 34.95, 0);

-- 3. Orders
INSERT INTO orders (customer_id, order_status)
VALUES
    (1, 'pending'),
    (1, 'shipped'),
    (2, 'processing'),
    (3, 'cancelled'),
    (4, 'pending');

-- 4. Order Items
INSERT INTO order_items
    (order_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 1, 79.99),
    (1, 2, 2, 29.50),
    (2, 3, 1, 229.99),
    (3, 2, 1, 29.50),
    (3, 4, 2, 45.00),
    (4, 5, 1, 34.95),
    (5, 1, 1, 79.99);

COMMIT;
