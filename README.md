# PostgreSQL Database Testing Project
[![PostgreSQL QA Tests](https://github.com/kjvidaja17/postgresql-qa-database-testing/actions/workflows/postgresql-qa.yml/badge.svg?branch=main)](https://github.com/kjvidaja17/postgresql-qa-database-testing/actions/workflows/postgresql-qa.yml)

A QA portfolio project demonstrating database testing techniques using PostgreSQL, SQL, PL/pgSQL, and PowerShell.

The project simulates an e-commerce database and validates data integrity, database constraints, CRUD operations, SQL queries, and transaction behavior through 29 test cases.

## Project Objectives

- Validate database records and relationships.
- Verify primary key, foreign key, UNIQUE, CHECK, and NOT NULL constraints.
- Perform positive and negative database testing.
- Validate CRUD operations and transaction rollback.
- Test SQL JOINs, aggregate functions, and subqueries.
- Automate test execution using PowerShell.
- Generate timestamped test execution logs.

## Technologies

- PostgreSQL 18.7
- SQL and PL/pgSQL
- PowerShell
- Git and GitHub

## Continuous Integration (CI)

Automated database tests are executed through GitHub Actions whenever changes are pushed to the `main` branch or a pull request targets `main`.

The workflow uses a GitHub-hosted Ubuntu environment with a PostgreSQL 18 service.

### CI Pipeline

1. Check out the GitHub repository.
2. Start a PostgreSQL 18 database service.
3. Install the PostgreSQL command-line client.
4. Create the test database.
5. Execute the database schema and sample data scripts.
6. Run the PowerShell automated test runner.
7. Validate all 29 test results.
8. Upload timestamped execution logs as workflow artifacts.

### CI Test Results

- Total automated test cases: 29
- Expected passing tests: 29
- Expected failures: 0
- Execution logs: Available as GitHub Actions artifacts.
- Artifact retention: 14 days.

The workflow also supports manual execution through GitHub Actions.

## Database Design

The project uses four related tables:

| Table | Description |
|---|---|
| customers | Customer information |
| products | Product catalog and inventory |
| orders | Customer orders |
| order_items | Products associated with orders |

## Test Coverage

| Test Category | Test IDs | Test Cases |
|---|---|---:|
| Record Validation | DB-001–DB-004 | 4 |
| Referential Integrity | DB-005–DB-008 | 4 |
| Negative Testing | DB-009–DB-012 | 4 |
| CRUD and Transactions | DB-013–DB-017 | 5 |
| JOIN and Query Validation | DB-018–DB-024 | 7 |
| Edge-Case Testing | DB-025–DB-029 | 5 |
| **Total** | **DB-001–DB-029** | **29** |

## Project Structure

~~~text
postgresql-qa-database-testing/
│
├── .github/
│   └── workflows/
│       └── postgresql-qa.yml
│
├── sql/
│   ├── 01_schema.sql
│   ├── 02_test_data.sql
│   ├── 03_record_validation_tests.sql
│   ├── 03_relationship_tests.sql
│   ├── 04_negative_tests.sql
│   ├── 05_crud_tests.sql
│   ├── 06_query_validation_tests.sql
│   ├── 07_edge_case_tests.sql
│   └── run_all_tests.sql
│
├── docs/
│   └── test-case-matrix.md
│
├── test-results/
│   └── .gitkeep
│
├── .gitignore
├── README.md
└── run-tests.ps1
~~~

## Prerequisites

- PostgreSQL 18 or compatible version
- PostgreSQL command-line tool (`psql`)
- Windows PowerShell
- A PostgreSQL user with permission to create databases and tables

Ensure that `psql` is accessible from PowerShell.

## Database Setup

Run these commands from the project root directory.

### 1. Create the test database

Connect to PostgreSQL:

~~~powershell
psql -U postgres -d postgres
~~~

Create the database:

~~~sql
CREATE DATABASE qa_ecommerce_test;
~~~

Exit psql:

~~~sql
\q
~~~

### 2. Create the database schema

~~~powershell
psql -U postgres -d qa_ecommerce_test -f .\sql\01_schema.sql
~~~

### 3. Insert sample test data

~~~powershell
psql -U postgres -d qa_ecommerce_test -f .\sql\02_test_data.sql
~~~

Run the schema and data setup only once on a newly created, empty test database.

## Execute the Automated Test Suite

From the project root directory, execute:

~~~powershell
.\run-tests.ps1
~~~

Enter your PostgreSQL password when prompted.

The PowerShell runner:

1. Connects to the test database.
2. Executes the master SQL test script.
3. Runs all six test groups.
4. Checks PostgreSQL's execution status.
5. Counts unique successful test IDs.
6. Generates a timestamped execution log.

Execution logs are saved in:

~~~text
test-results/
~~~

Generated log files are excluded from Git through `.gitignore`.

## Test Results

Latest verified local execution (December 12, 2026):

| Metric | Result |
|---|---:|
| Total test cases | 29 |
| Passed | 29 |
| Failed | 0 |
| Pass rate | 100% |

## Documentation

See [Test Case Matrix](docs/test-case-matrix.md) for the individual test scenarios and expected results.

## Notes

- All test data is synthetic.
- Record-count tests assume the original sample dataset has not been modified.
- The test runner is designed for the supplied database schema and sample data.
- These tests validate database behavior; they do not replace application-level, API, or UI testing.
