# Day 01 – MySQL Basics and Constraints

## Overview

This folder contains the SQL practical exercises completed as part of the **MCA MySQL Practical Course (2026–2027)**.

The session focuses on understanding MySQL and MySQL Workbench, creating databases and tables, working with different data types, inserting records, and implementing database constraints.

## Learning Objectives

- Understand MySQL Server and MySQL Workbench.
- Execute SQL statements using the SQL Editor.
- Create and select databases.
- Create tables using appropriate data types.
- Understand different database constraints.
- Insert records into tables.
- Test constraints using valid and invalid data.
- Inspect database and table structures.

## Software Requirements

| Software | Purpose |
|---|---|
| MySQL Community Server | Database management system |
| MySQL Workbench | Graphical interface for executing SQL |
| Git | Version control |
| GitHub | Online repository for practical records |

## Topics Covered

### 1. Basic MySQL Commands

The following basic SQL commands were practiced:

```sql
SELECT VERSION();
SHOW DATABASES;
CREATE DATABASE database_name;
USE database_name;
SELECT DATABASE();
SHOW TABLES;
```

### 2. MySQL Data Types

| Data Type | Description |
|---|---|
| INT | Stores integer values |
| BIGINT | Stores large integer values |
| DECIMAL | Stores exact decimal values |
| FLOAT | Stores approximate decimal values |
| CHAR | Stores fixed-length character strings |
| VARCHAR | Stores variable-length character strings |
| DATE | Stores date values |
| DATETIME | Stores date and time values |
| TIME | Stores time values |
| TEXT | Stores long text |

### 3. Database Constraints

| Constraint / Attribute | Purpose |
|---|---|
| PRIMARY KEY | Uniquely identifies each record |
| AUTO_INCREMENT | Generates IDs automatically |
| NOT NULL | Prevents NULL values |
| UNIQUE | Prevents duplicate values |
| DEFAULT | Assigns a default value |
| CHECK | Validates specified conditions |
| FOREIGN KEY | Establishes relationships between tables |

### 4. Tables Created

**Database Name:** `college_db`

| Table Name | Description |
|---|---|
| department | Stores department information |
| student | Stores student details and department references |
| course | Stores course information |

## Folder Structure

```text
Day1_MySQL_Basics/
│
├── 01_database_creation.sql
├── 02_department_table.sql
├── 03_student_table.sql
├── 04_course_table.sql
├── 05_constraint_testing.sql
├── Session1_MySQL_26PMC120.sql
└── README.md
```

## SQL Files Description

| File Name | Description |
|---|---|
| `01_database_creation.sql` | Creates and selects the college database |
| `02_department_table.sql` | Creates the department table |
| `03_student_table.sql` | Creates the student table with constraints |
| `04_course_table.sql` | Creates the course table |
| `05_constraint_testing.sql` | Tests different database constraints |
| `Session1_MySQL_26PMC120.sql` | Contains Session 1 SQL practical exercises |

## Practical Verification

The following SQL commands are used to verify database and table creation:

```sql
-- Display all databases
SHOW DATABASES;

-- Select the college database
USE college_db;

-- Display all tables
SHOW TABLES;

-- Describe table structures
DESCRIBE department;
DESCRIBE student;
DESCRIBE course;
```

## Learning Outcomes

Gained practical experience in:

- Creating and managing databases.
- Creating tables using appropriate data types.
- Implementing database constraints.
- Inserting records into tables.
- Testing valid and invalid data.
- Inspecting database and table structures using MySQL Workbench.

## Practical Status

- [x] MySQL Server connection
- [x] Database creation
- [x] Department table creation
- [x] Student table creation
- [x] Course table creation
- [x] Constraint testing
- [ ] Library database assignment

## Course Information

| Details | Information |
|Name| Sreelakshmi K H|
|Register Number| 26pmc155|
| Course | Master of Computer Applications (MCA) |
| Academic Year | 2026–2027 |
| Session | Day 01 – MySQL Basics and Constraints |
| Database | MySQL |
| Database Name | `college_db` |

---

**Practical Session 01 – MySQL Basics and Constraints**

*Master of Computer Applications (MCA) | Academic Year 2026–2027*
