# Assignment-5-DDL-Commands-and-Constraints# MySQL Assignment 1 – DDL Commands & Constraints

## 1. Project Overview

This assignment focuses on Data Definition Language (DDL) commands and constraints in MySQL. It demonstrates how to create databases and tables, modify table structures, rename tables, truncate records, and drop database objects.

The assignment also covers the implementation of SQL constraints to maintain data accuracy, consistency, and integrity in an Employee Database.

## 2. Objectives

- Create an Employee database.
- Create Departments, Location, and Employees tables.
- Modify table structures using ALTER commands.
- Rename tables using RENAME.
- Remove all records using TRUNCATE.
- Delete tables and databases using DROP.
- Apply SQL constraints to maintain data integrity.
- Establish relationships between tables using foreign keys.

## 3. Database Schema

**Database Name:** employee

The database contains three tables:

| Table Name | Description |
|---|---|
| Departments | Stores department IDs and department names. |
| Location | Stores location IDs and location details. |
| Employees | Stores employee details, salary, designation, and department and location references. |

## 4. DDL Commands Implemented

### 4.1 CREATE
Created the employee database and the three required tables.

### 4.2 ALTER
Performed the following table modifications:

- Added an email column to Employees.
- Modified the designation column data type from VARCHAR(10) to VARCHAR(100).
- Dropped the age column.
- Renamed hire_date to date_of_joining.

### 4.3 RENAME
Renamed:
- Departments to Department_Info.
- Location to Locations.

### 4.4 TRUNCATE
Used TRUNCATE TABLE Employees to remove all records while retaining the table structure.

### 4.5 DROP
Dropped the Employees table and the employee database.

## 5. SQL Constraints Implemented

The database was recreated with the following constraints:

| Constraint | Purpose |
|---|---|
| PRIMARY KEY | Uniquely identifies each record. |
| NOT NULL | Prevents NULL values. |
| UNIQUE | Prevents duplicate values. |
| AUTO_INCREMENT | Automatically generates sequential IDs. |
| ENUM | Restricts gender values to M or F. |
| CHECK | Ensures employee age is 18 or above. |
| DEFAULT | Automatically assigns the current date as hire_date. |
| FOREIGN KEY | Establishes relationships between tables. |

## 6. Final Table Structure

### Departments
- department_id – INT, PRIMARY KEY
- department_name – VARCHAR(100), NOT NULL, UNIQUE

### Location
- location_id – INT, AUTO_INCREMENT, PRIMARY KEY
- location – VARCHAR(100), NOT NULL, UNIQUE

### Employees
- employee_id – INT, PRIMARY KEY
- employee_name – VARCHAR(50), NOT NULL
- gender – ENUM('M','F')
- age – INT, CHECK(age >= 18)
- hire_date – DATE, DEFAULT CURRENT_DATE
- designation – VARCHAR(100)
- department_id – INT, FOREIGN KEY
- location_id – INT, FOREIGN KEY
- salary – DECIMAL(10,2)

## 7. Relationships

The Employees table is connected to the Departments and Location tables through foreign keys.

- Employees.department_id references Departments.department_id.
- Employees.location_id references Location.location_id.

These relationships help maintain referential integrity in the database.

## 8. Verification Commands

The following commands were used to verify database and table structures:

```sql
SHOW DATABASES;
USE employee;
SHOW TABLES;

DESC departments;
DESC location;
DESC employees;

SELECT * FROM employees;
```

## 9. Key Learnings

Through this assignment, I gained practical experience in:

- Database and table creation.
- Modifying existing table structures.
- Understanding different DDL commands.
- Implementing SQL constraints.
- Establishing relationships using foreign keys.
- Maintaining data integrity and consistency.

## 10. Conclusion

This assignment helped me develop a practical understanding of MySQL DDL commands and constraints. It improved my knowledge of database management, table operations, data validation, and relational database concepts.
