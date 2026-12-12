
-- ============================================
-- QA DATABASE TESTING PROJECT
-- RECORD COUNT VALIDATION
-- ============================================

DO $$
DECLARE
    v_count BIGINT;
BEGIN

    -- DB-001: Customer record count
    SELECT COUNT(*) INTO v_count FROM customers;

    IF v_count <> 4 THEN
        RAISE EXCEPTION 'DB-001 FAIL: Expected 4 customers, found %', v_count;
    END IF;

    RAISE NOTICE 'DB-001 PASS: Customer record count verified';


    -- DB-002: Product record count
    SELECT COUNT(*) INTO v_count FROM products;

    IF v_count <> 5 THEN
        RAISE EXCEPTION 'DB-002 FAIL: Expected 5 products, found %', v_count;
    END IF;

    RAISE NOTICE 'DB-002 PASS: Product record count verified';


    -- DB-003: Order record count
    SELECT COUNT(*) INTO v_count FROM orders;

    IF v_count <> 5 THEN
        RAISE EXCEPTION 'DB-003 FAIL: Expected 5 orders, found %', v_count;
    END IF;

    RAISE NOTICE 'DB-003 PASS: Order record count verified';


    -- DB-004: Order item record count
    SELECT COUNT(*) INTO v_count FROM order_items;

    IF v_count <> 7 THEN
        RAISE EXCEPTION 'DB-004 FAIL: Expected 7 order items, found %', v_count;
    END IF;

    RAISE NOTICE 'DB-004 PASS: Order item record count verified';

END $$;
