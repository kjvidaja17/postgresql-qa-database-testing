
-- ============================================
-- QA DATABASE TESTING PROJECT
-- CRUD Operation Tests
-- ============================================

-- DB-013 to DB-016: CREATE, READ, UPDATE, DELETE

DO $$
DECLARE
    v_customer_id INTEGER;
BEGIN

    -- DB-013: CREATE
    INSERT INTO customers (full_name, email)
    VALUES ('CRUD QA Test', 'crud.qa@example.com')
    RETURNING customer_id INTO v_customer_id;

    RAISE NOTICE 'DB-013 PASS: Customer created';

    -- DB-014: READ
    IF NOT EXISTS (
        SELECT 1
        FROM customers
        WHERE customer_id = v_customer_id
          AND email = 'crud.qa@example.com'
    ) THEN
        RAISE EXCEPTION 'DB-014 FAIL: Created customer not found';
    END IF;

    RAISE NOTICE 'DB-014 PASS: Customer retrieved';

    -- DB-015: UPDATE
    UPDATE customers
    SET full_name = 'CRUD QA Updated'
    WHERE customer_id = v_customer_id;

    IF NOT EXISTS (
        SELECT 1
        FROM customers
        WHERE customer_id = v_customer_id
          AND full_name = 'CRUD QA Updated'
    ) THEN
        RAISE EXCEPTION 'DB-015 FAIL: Customer update unsuccessful';
    END IF;

    RAISE NOTICE 'DB-015 PASS: Customer updated';

    -- DB-016: DELETE
    DELETE FROM customers
    WHERE customer_id = v_customer_id;

    IF FOUND = FALSE THEN
        RAISE EXCEPTION 'DB-016 FAIL: Customer was not deleted';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM customers
        WHERE customer_id = v_customer_id
    ) THEN
        RAISE EXCEPTION 'DB-016 FAIL: Customer still exists';
    END IF;

    RAISE NOTICE 'DB-016 PASS: Customer deleted';

END $$;


-- DB-017: TRANSACTION ROLLBACK

BEGIN;

INSERT INTO customers (full_name, email)
VALUES ('Rollback QA Test', 'rollback.qa@example.com');

ROLLBACK;


-- Verify that the rolled-back record does not exist

DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM customers
        WHERE email = 'rollback.qa@example.com'
    ) THEN
        RAISE EXCEPTION 'DB-017 FAIL: Rollback did not remove the record';
    END IF;

    RAISE NOTICE 'DB-017 PASS: Transaction rollback verified';
END $$;
