-- ============================================
-- QA DATABASE TESTING PROJECT
-- JOIN AND AGGREGATE QUERY VALIDATION
-- ============================================

DO $$
DECLARE
    v_name TEXT;
    v_count BIGINT;
    v_total NUMERIC(10,2);
BEGIN

    -- DB-018: Verify customer information through JOIN
    SELECT c.full_name
    INTO v_name
    FROM orders o
    INNER JOIN customers c
        ON o.customer_id = c.customer_id
    WHERE o.order_id = 1;

    IF v_name IS DISTINCT FROM 'Alice Johnson' THEN
        RAISE EXCEPTION 'DB-018 FAIL: Incorrect customer returned';
    END IF;

    RAISE NOTICE 'DB-018 PASS: Customer JOIN verified';


    -- DB-019: Verify products belonging to order 1
    SELECT COUNT(*)
    INTO v_count
    FROM order_items oi
    INNER JOIN products p
        ON oi.product_id = p.product_id
    WHERE oi.order_id = 1;

    IF v_count <> 2 THEN
        RAISE EXCEPTION 'DB-019 FAIL: Expected 2 products, got %', v_count;
    END IF;

    RAISE NOTICE 'DB-019 PASS: Order product JOIN verified';


    -- DB-020: Verify total for order 1
    SELECT COALESCE(SUM(quantity * unit_price), 0)
    INTO v_total
    FROM order_items
    WHERE order_id = 1;

    IF v_total <> 138.99 THEN
        RAISE EXCEPTION 'DB-020 FAIL: Incorrect order total: %', v_total;
    END IF;

    RAISE NOTICE 'DB-020 PASS: Order 1 total verified';


    -- DB-021: Verify total for order 3
    SELECT COALESCE(SUM(quantity * unit_price), 0)
    INTO v_total
    FROM order_items
    WHERE order_id = 3;

    IF v_total <> 119.50 THEN
        RAISE EXCEPTION 'DB-021 FAIL: Incorrect order total: %', v_total;
    END IF;

    RAISE NOTICE 'DB-021 PASS: Order 3 total verified';


    -- DB-022: Verify customer's order count
    SELECT COUNT(*)
    INTO v_count
    FROM orders
    WHERE customer_id = 1;

    IF v_count <> 2 THEN
        RAISE EXCEPTION 'DB-022 FAIL: Expected 2 orders, got %', v_count;
    END IF;

    RAISE NOTICE 'DB-022 PASS: Customer order count verified';


    -- DB-023: Verify pending order count
    SELECT COUNT(*)
    INTO v_count
    FROM orders
    WHERE order_status = 'pending';

    IF v_count <> 2 THEN
        RAISE EXCEPTION 'DB-023 FAIL: Expected 2 pending orders, got %', v_count;
    END IF;

    RAISE NOTICE 'DB-023 PASS: Order status aggregation verified';


    -- DB-024: Verify every order has at least one item
    SELECT COUNT(*)
    INTO v_count
    FROM orders o
    WHERE NOT EXISTS (
        SELECT 1
        FROM order_items oi
        WHERE oi.order_id = o.order_id
    );

    IF v_count <> 0 THEN
        RAISE EXCEPTION 'DB-024 FAIL: Found % orders without items', v_count;
    END IF;

    RAISE NOTICE 'DB-024 PASS: Orders without items check verified';

END $$;