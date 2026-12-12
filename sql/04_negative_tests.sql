
-- ============================================
-- QA DATABASE TESTING PROJECT
-- Negative Database Tests
-- ============================================

\set ON_ERROR_STOP on

-- DB-009: Duplicate customer email
-- Expected: UNIQUE constraint violation

DO $$
BEGIN
    BEGIN
        INSERT INTO customers (full_name, email)
        VALUES ('Duplicate Email Test', 'alice@example.com');

        RAISE EXCEPTION 'DB-009 FAIL: Duplicate email was accepted';
    EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'DB-009 PASS: Duplicate email rejected';
    END;
END $$;


-- DB-010: Invalid customer foreign key
-- Expected: FOREIGN KEY constraint violation

DO $$
BEGIN
    BEGIN
        INSERT INTO orders (customer_id, order_status)
        VALUES (-999999, 'pending');

        RAISE EXCEPTION 'DB-010 FAIL: Invalid customer ID was accepted';
    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE NOTICE 'DB-010 PASS: Invalid customer ID rejected';
    END;
END $$;


-- DB-011: Zero product price
-- Expected: CHECK constraint violation

DO $$
BEGIN
    BEGIN
        INSERT INTO products
            (sku, product_name, unit_price, stock_quantity)
        VALUES
            ('QA-NEG-001', 'Invalid Price Test', 0, 10);

        RAISE EXCEPTION 'DB-011 FAIL: Zero product price was accepted';
    EXCEPTION
        WHEN check_violation THEN
            RAISE NOTICE 'DB-011 PASS: Zero product price rejected';
    END;
END $$;


-- DB-012: Missing required customer name
-- Expected: NOT NULL constraint violation

DO $$
BEGIN
    BEGIN
        INSERT INTO customers (full_name, email)
        VALUES (NULL, 'null-name-test@example.com');

        RAISE EXCEPTION 'DB-012 FAIL: Missing customer name was accepted';
    EXCEPTION
        WHEN not_null_violation THEN
            RAISE NOTICE 'DB-012 PASS: Missing customer name rejected';
    END;
END $$;
