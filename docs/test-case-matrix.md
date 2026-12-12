\# Database Test Case Matrix



\## Project

PostgreSQL E-commerce Database Testing



\## Test Environment

\- Database: PostgreSQL 18.7

\- Database: qa\_ecommerce\_test

\- Testing type: Database validation, negative testing,

&#x20; referential integrity, CRUD, SQL query validation



\## Test Execution Results



| Test ID | Test Scenario | Expected Result | Actual Result | Status |

|---|---|---|---|---|

| DB-001 | Customer record count | 4 | 4 | PASS |

| DB-002 | Product record count | 5 | 5 | PASS |

| DB-003 | Order record count | 5 | 5 | PASS |

| DB-004 | Order item record count | 7 | 7 | PASS |

| DB-005 | Orders reference valid customers | No orphan records | 0 | PASS |

| DB-006 | Order items reference valid orders | No orphan records | 0 | PASS |

| DB-007 | Order items reference valid products | No orphan records | 0 | PASS |

| DB-008 | Duplicate products within an order | No duplicates | 0 | PASS |

| DB-009 | Duplicate customer email rejected | UNIQUE violation | Rejected | PASS |

| DB-010 | Invalid customer foreign key rejected | FK violation | Rejected | PASS |

| DB-011 | Zero product price rejected | CHECK violation | Rejected | PASS |

| DB-012 | NULL customer name rejected | NOT NULL violation | Rejected | PASS |

| DB-013 | Create customer | Record inserted | Successful | PASS |

| DB-014 | Retrieve customer | Correct record returned | Successful | PASS |

| DB-015 | Update customer | Record updated | Successful | PASS |

| DB-016 | Delete customer | Record deleted | Successful | PASS |

| DB-017 | Transaction rollback | Insert reversed | Verified | PASS |

| DB-018 | Customer JOIN | Alice Johnson | Correct | PASS |

| DB-019 | Products in order 1 | 2 products | 2 | PASS |

| DB-020 | Order 1 total | 138.99 | 138.99 | PASS |

| DB-021 | Order 3 total | 119.50 | 119.50 | PASS |

| DB-022 | Customer 1 order count | 2 | 2 | PASS |

| DB-023 | Pending order count | 2 | 2 | PASS |

| DB-024 | Orders without items | 0 | 0 | PASS |

| DB-025 | Unsupported order status rejected | CHECK violation | Rejected | PASS |

| DB-026 | Negative product stock rejected | CHECK violation | Rejected | PASS |

| DB-027 | Zero order-item quantity rejected | CHECK violation | Rejected | PASS |

| DB-028 | Deletion of customer with existing orders rejected | FK violation | Rejected | PASS |

| DB-029 | Deletion of referenced product rejected | FK violation | Rejected | PASS |



\## Summary



\- Total test cases: 29

\- Passed: 29

\- Failed: 0

\- Pass rate: 100%



\## Conclusion



All 29 executed test cases passed.



Testing covered record validation, referential integrity,

database constraints, negative testing, CRUD operations,

transaction rollback, JOIN operations, aggregate queries,

and database edge cases.



PostgreSQL correctly handled the tested valid and invalid

operations.
