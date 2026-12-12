

\# PostgreSQL Database Testing Project



A QA portfolio project demonstrating database testing techniques using PostgreSQL, SQL, PL/pgSQL, and PowerShell.



The project simulates an e-commerce database and validates data integrity, database constraints, CRUD operations, SQL queries, and transaction behavior through 29 test cases.



\## Project Objectives



\- Validate database records and relationships.

\- Verify primary key, foreign key, UNIQUE, CHECK, and NOT NULL constraints.

\- Perform positive and negative database testing.

\- Validate CRUD operations and transaction rollback.

\- Test SQL JOINs, aggregate functions, and subqueries.

\- Automate test execution using PowerShell.

\- Generate timestamped test execution logs.



\## Technologies



\- PostgreSQL 18.7

\- SQL and PL/pgSQL

\- PowerShell

\- Git and GitHub



\## Database Design



The project uses four related tables:



| Table | Description |

|---|---|

| customers | Customer information |

| products | Product catalog and inventory |

| orders | Customer orders |

| order\_items | Products associated with orders |



\## Test Coverage



| Test Category | Test IDs | Test Cases |

|---|---|---:|

| Record Validation | DB-001–DB-004 | 4 |

| Referential Integrity | DB-005–DB-008 | 4 |

| Negative Testing | DB-009–DB-012 | 4 |

| CRUD and Transactions | DB-013–DB-017 | 5 |

| JOIN and Query Validation | DB-018–DB-024 | 7 |

| Edge-Case Testing | DB-025–DB-029 | 5 |

| \*\*Total\*\* | | \*\*29\*\* |



\## Project Structure



```text

postgresql-qa-database-testing/

│

├── sql/

│   ├── 01\_schema.sql

│   ├── 02\_test\_data.sql

│   ├── 03\_record\_validation\_tests.sql

│   ├── 03\_relationship\_tests.sql

│   ├── 04\_negative\_tests.sql

│   ├── 05\_crud\_tests.sql

│   ├── 06\_query\_validation\_tests.sql

│   ├── 07\_edge\_case\_tests.sql

│   └── run\_all\_tests.sql

│

├── docs/

│   └── test-case-matrix.md

│

├── test-results/

│   └── test\_run\_\*.log

│

├── run-tests.ps1

└── README.md

```



\## Prerequisites



\- PostgreSQL 18 or compatible version

\- PostgreSQL command-line tool (`psql`)

\- Windows PowerShell

\- A PostgreSQL user with permission to create databases and tables



Ensure that `psql` is accessible from PowerShell.



\## Database Setup



\### 1. Create the test database



Connect to PostgreSQL:



```powershell

psql -U postgres -d postgres

```



Create the database:



```sql

CREATE DATABASE qa\_ecommerce\_test;

```



Exit psql:



```sql

\\q

```



\### 2. Create the database schema



From the project root directory:



```powershell

psql -U postgres -d qa\_ecommerce\_test -f .\\sql\\01\_schema.sql

```



\### 3. Insert sample test data



```powershell

psql -U postgres -d qa\_ecommerce\_test -f .\\sql\\02\_test\_data.sql

```



\## Execute the Automated Test Suite



From the project root directory, execute:



```powershell

.\\run-tests.ps1

```



Enter your PostgreSQL password when prompted.



The PowerShell runner:



1\. Connects to the test database.

2\. Executes the master SQL test script.

3\. Runs all six test groups.

4\. Checks PostgreSQL's execution status.

5\. Counts unique successful test IDs.

6\. Generates a timestamped execution log.



Execution logs are saved in:



```text

test-results/

```



\## Test Results



Latest verified local execution:



| Metric | Result |

|---|---:|

| Total test cases | 29 |

| Passed | 29 |

| Failed | 0 |

| Pass rate | 100% |



\## Documentation



See \[Test Case Matrix](docs/test-case-matrix.md) for the individual test scenarios and expected results.



\## Notes



\- The test data is synthetic.

\- Record-count tests assume the original sample dataset has not been modified.

\- The test runner is designed for the supplied database schema and sample data.

\- These tests validate database behavior; they do not replace application-level, API, or UI testing.
