
-- ============================================
-- QA DATABASE TESTING PROJECT
-- MASTER TEST EXECUTION SCRIPT
-- PostgreSQL 18.7
-- ============================================

-- Stop execution when a SQL script encounters an error.
\set ON_ERROR_STOP on

\echo ''
\echo '============================================'
\echo 'STARTING DATABASE QA TEST SUITE'
\echo '============================================'

\echo ''
\echo 'Running DB-001 to DB-004: Record Validation'
\i sql/03_record_validation_tests.sql

\echo ''
\echo 'Running DB-005 to DB-008: Referential Integrity'
\i sql/03_relationship_tests.sql

\echo ''
\echo 'Running DB-009 to DB-012: Negative Testing'
\i sql/04_negative_tests.sql

\echo ''
\echo 'Running DB-013 to DB-017: CRUD and Transactions'
\i sql/05_crud_tests.sql

\echo ''
\echo 'Running DB-018 to DB-024: JOIN and Query Validation'
\i sql/06_query_validation_tests.sql

\echo ''
\echo 'Running DB-025 to DB-029: Edge-Case Testing'
\i sql/07_edge_case_tests.sql

\echo ''
\echo '============================================'
\echo 'DATABASE QA TEST SUITE EXECUTION FINISHED'
\echo 'Expected test cases: 29'
\echo '============================================'
