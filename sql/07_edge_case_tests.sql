
-- ============================================
-- QA DATABASE TESTING PROJECT
-- DATABASE EDGE-CASE TESTS
-- ============================================

\set ON_ERROR_STOP on

-- DB-025: Invalid order status
-- Expected: CHECK constraint violation

DO $$
BEGIN
    BEGIN
        INSERT INTO orders (customer_id, order_status)
        VALUES (1, 'refunded');

        RAISE EXCEPTION 'DB-025 FAIL: Invalid order status accepted';
    EXCEPTION
        WHEN check_violation THEN
            RAISE NOTICE 'DB-025 PASS: Invalid order status rejected';
    END;
END $$;


-- DB-026: Negative product stock
-- Expected: CHECK constraint violation

DO $$
BEGIN
    BEGIN
        INSERT INTO products
            (sku, product_name, unit_price, stock_quantity)
        VALUES
            ('QA-EDGE-001', 'Negative Stock Test', 15.00, -5);

        RAISE EXCEPTION 'DB-026 FAIL: Negative stock accepted';
    EXCEPTION
        WHEN check_violation THEN
            RAISE NOTICE 'DB-026 PASS: Negative stock rejected';
    END;
END $$;


-- DB-027: Zero order item quantity
-- Expected: CHECK constraint violation

DO $$
BEGIN
    BEGIN
        INSERT INTO order_items
            (order_id, product_id, quantity, unit_price)
        VALUES
            (1, 3, 0, 229.99);

        RAISE EXCEPTION 'DB-027 FAIL: Zero quantity accepted';
    EXCEPTION
        WHEN check_violation THEN
            RAISE NOTICE 'DB-027 PASS: Zero quantity rejected';
    END;
END $$;


-- DB-028: Delete customer referenced by orders
-- Expected: FOREIGN KEY constraint violation

DO $$
BEGIN
    BEGIN
        DELETE FROM customers
        WHERE customer_id = 1;

        RAISE EXCEPTION 'DB-028 FAIL: Referenced customer deleted';
    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE NOTICE 'DB-028 PASS: Referenced customer deletion rejected';
    END;

    IF NOT EXISTS (
        SELECT 1 FROM customers WHERE customer_id = 1
    ) THEN
        RAISE EXCEPTION 'DB-028 FAIL: Customer record no longer exists';
    END IF;
END $$;


-- DB-029: Delete product referenced by order items
-- Expected: FOREIGN KEY constraint violation

DO $$
BEGIN
    BEGIN
        DELETE FROM products
        WHERE product_id = 1;

        RAISE EXCEPTION 'DB-029 FAIL: Referenced product deleted';
    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE NOTICE 'DB-029 PASS: Referenced product deletion rejected';
    END;

    IF NOT EXISTS (
        SELECT 1 FROM products WHERE product_id = 1
    ) THEN
        RAISE EXCEPTION 'DB-029 FAIL: Product record no longer exists';
    END IF;
END $$;
