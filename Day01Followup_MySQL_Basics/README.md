
=======
# Day 01 – MySQL Follow-up Exercises

## Overview

This folder contains the follow-up SQL practical exercises completed as part of the **MCA MySQL Practical Course (2026–2027)**.

The session focuses on manipulating existing records, modifying table structures, retrieving specific records using filtering conditions, sorting query results, grouping data, and combining information from multiple tables.

## Learning Objectives

- Insert records into existing database tables.
- Update existing records using UPDATE statements.
- Delete records using DELETE statements.
- Understand the role of foreign key constraints during deletion.
- Modify table structures using ALTER TABLE.
- Add, modify, and drop columns.
- Retrieve records using SELECT statements.
- Apply filtering conditions using WHERE.
- Understand pattern matching using LIKE.
- Sort records using ORDER BY.
- Perform aggregate operations using COUNT() and AVG().
- Group records using GROUP BY.
- Combine related information using INNER JOIN.
- Understand MySQL Safe Update Mode.

## Software Requirements

| Software | Purpose |
|---|---|
| MySQL Community Server | Database management system |
| MySQL Workbench | Executing and managing SQL queries |
| Git | Version control |
| GitHub | Maintaining practical records |

## Topics Covered

### 1. Data Manipulation Language (DML)

| Command | Purpose |
|---|---|
| INSERT | Adds new records to a table |
| UPDATE | Modifies existing records |
| DELETE | Removes records from a table |
| SELECT | Retrieves records from a table |

### 2. ALTER TABLE Operations

| Operation | Purpose |
|---|---|
| ADD COLUMN | Adds a new column |
| MODIFY COLUMN | Changes the definition of an existing column |
| DROP COLUMN | Removes an existing column |

### 3. Filtering and Sorting

| Command / Operator | Purpose |
|---|---|
| WHERE | Filters records based on conditions |
| AND | Combines multiple conditions |
| OR | Checks whether at least one condition is true |
| LIKE | Performs pattern matching |
| ORDER BY | Sorts query results |
| ASC | Sorts in ascending order |
| DESC | Sorts in descending order |

### 4. Aggregate Functions

| Function | Purpose |
|---|---|
| COUNT() | Counts the number of records |
| AVG() | Calculates the average value |
| SUM() | Calculates the total value |
| MIN() | Finds the minimum value |
| MAX() | Finds the maximum value |

### 5. Grouping and Joining

| Command | Purpose |
|---|---|
| GROUP BY | Groups records having the same values |
| INNER JOIN | Retrieves matching records from multiple tables |
| ON | Specifies the joining condition |

### 6. Foreign Key and Safe Delete Practice

- Understand parent and child table relationships.
- Attempt to delete a department referenced by student records.
- Observe foreign key constraint violations.
- Understand when a parent record can be deleted.
- Learn how foreign key constraints protect referential integrity.

### 7. MySQL Safe Update Mode

- Understand MySQL Safe Update Mode.
- Identify Error Code 1175.
- Learn how to disable and enable Safe Update Mode.
- Perform UPDATE operations using key columns.

## SQL Files Description

| File Name | Description |
|---|---|
| `insert_modify_alter.sql` | Contains INSERT, UPDATE, DELETE, and ALTER TABLE operations. |
| `Quering table using filter and sorts .sql` | Contains SQL queries for retrieving, filtering, sorting, and analysing table records. |

## Practical Verification

The following SQL commands can be used to inspect and verify database operations:

```sql
>>>>>>> ba8ebb31a9b7b8f4b7f8d85c2e8286c533081d40
-- Display all databases
SHOW DATABASES;

-- Select the college database
USE college_db;

-- Display all tables
SHOW TABLES;

-- Inspect table structures
DESCRIBE student;
DESCRIBE department;

-- Retrieve student records
SELECT * FROM student;

-- Retrieve department records
SELECT * FROM department;
<<<<<<< HEAD
Learning Outcomes
Gained practical experience in:

Inserting and modifying database records.
Deleting records while understanding foreign key restrictions.
Changing existing table structures using ALTER TABLE.
Retrieving records using SELECT queries.
Applying filtering and sorting conditions.
Performing aggregate calculations.
Grouping records using GROUP BY.
Combining information from related tables using INNER JOIN.
Understanding referential integrity.
Handling MySQL Safe Update Mode.
Course Information
| Details | Information | |Name| Sreelakshmi K H| |Register Number| 26pmc155| | Course | Master of Computer Applications (MCA) | | Academic Year | 2026–2027 | | Session | Day 01 – MySQL Follow-up Exercises | | Database | MySQL | | Database Name | college_db |

Practical Session – MySQL Follow-up Exercises

Master of Computer Applications (MCA) | Academic Year 2026–2027
=======
```

## Learning Outcomes

Gained practical experience in:

- Inserting and modifying database records.
- Deleting records while understanding foreign key restrictions.
- Changing existing table structures using ALTER TABLE.
- Retrieving records using SELECT queries.
- Applying filtering and sorting conditions.
- Performing aggregate calculations.
- Grouping records using GROUP BY.
- Combining information from related tables using INNER JOIN.
- Understanding referential integrity.
- Handling MySQL Safe Update Mode.

## Course Information

| Details | Information |
|Name| Sreelakshmi K H|
|Register Number| 26pmc155|
| Course | Master of Computer Applications (MCA) |
| Academic Year | 2026–2027 |
| Session | Day 01 – MySQL Follow-up Exercises |
| Database | MySQL |
| Database Name | `college_db` |

---

**Practical Session – MySQL Follow-up Exercises**

*Master of Computer Applications (MCA) | Academic Year 2026–2027*
>>>>>>> ba8ebb31a9b7b8f4b7f8d85c2e8286c533081d40
