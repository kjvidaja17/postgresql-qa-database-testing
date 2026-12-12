
-- ============================================
-- QA DATABASE TESTING PROJECT
-- REFERENTIAL INTEGRITY TESTS
-- ============================================

DO $$
DECLARE
    v_count BIGINT;
BEGIN

    -- DB-005: Orders must reference valid customers
    SELECT COUNT(*)
    INTO v_count
    FROM orders o
    LEFT JOIN customers c
        ON o.customer_id = c.customer_id
    WHERE c.customer_id IS NULL;

    IF v_count <> 0 THEN
        RAISE EXCEPTION 'DB-005 FAIL: Found % invalid customer references', v_count;
    END IF;

    RAISE NOTICE 'DB-005 PASS: Customer references verified';


    -- DB-006: Order items must reference valid orders
    SELECT COUNT(*)
    INTO v_count
    FROM order_items oi
    LEFT JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_id IS NULL;

    IF v_count <> 0 THEN
        RAISE EXCEPTION 'DB-006 FAIL: Found % invalid order references', v_count;
    END IF;

    RAISE NOTICE 'DB-006 PASS: Order references verified';


    -- DB-007: Order items must reference valid products
    SELECT COUNT(*)
    INTO v_count
    FROM order_items oi
    LEFT JOIN products p
        ON oi.product_id = p.product_id
    WHERE p.product_id IS NULL;

    IF v_count <> 0 THEN
        RAISE EXCEPTION 'DB-007 FAIL: Found % invalid product references', v_count;
    END IF;

    RAISE NOTICE 'DB-007 PASS: Product references verified';


    -- DB-008: No duplicate products within an order
    SELECT COUNT(*)
    INTO v_count
    FROM (
        SELECT order_id, product_id
        FROM order_items
        GROUP BY order_id, product_id
        HAVING COUNT(*) > 1
    ) duplicates;

    IF v_count <> 0 THEN
        RAISE EXCEPTION 'DB-008 FAIL: Found % duplicate combinations', v_count;
    END IF;

    RAISE NOTICE 'DB-008 PASS: Duplicate product check verified';

END $$;
