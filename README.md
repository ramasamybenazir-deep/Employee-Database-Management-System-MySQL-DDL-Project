# Employee-Database-Management-System-MySQL-DDL-Project
Project Overview

This project demonstrates the design and management of an Employee Database Management System using MySQL DDL (Data Definition Language) commands.

The database is designed to store and manage information related to:

Employees
Departments
Locations

The project focuses on creating database objects, modifying table structures, managing tables, and enforcing data integrity using appropriate constraints and relationships.

🎯 Project Objectives

The main objectives of this project are:

Create and manage a MySQL database.
Create tables using appropriate data types.
Establish primary key and foreign key relationships.
Modify table structures using ALTER TABLE.
Rename database tables.
Remove table records using TRUNCATE.
Delete database objects using DROP.
Apply constraints to maintain data integrity.
Implement relationships between Employees, Departments, and Locations.
Use AUTO_INCREMENT, CHECK, NOT NULL, UNIQUE, PRIMARY KEY, and FOREIGN KEY constraints.
🗂️ Database Structure

The project contains three main tables:

1. Departments


2. Location

Stores information about employee work locations.

3. Employees

Stores employee-related information.


🔗 Database Relationships

The Employees table is connected to the Departments and Location tables using foreign keys.

Departments
    |
    | department_id
    |
    | 1
    |
    | *
Employees
    |
    | location_id
    |
    | *
    |
Location
Relationships
Departments.department_id
          ↓
Employees.department_id
Location.location_id
          ↓
Employees.location_id

This ensures that employees can only be assigned to valid departments and locations.

🛠️ SQL Concepts Used

This project demonstrates the following MySQL concepts:

DDL Commands
CREATE DATABASE
CREATE TABLE
ALTER TABLE
RENAME TABLE
TRUNCATE TABLE
DROP TABLE
DROP DATABASE
Constraints
PRIMARY KEY
FOREIGN KEY
NOT NULL
UNIQUE
CHECK
AUTO_INCREMENT
DEFAULT
🔄 Table Modification Tasks

The project also demonstrates how to modify an existing table.

Add Email Column
ALTER TABLE Employees
ADD COLUMN email VARCHAR(150);
Modify Designation
ALTER TABLE Employees
MODIFY COLUMN designation VARCHAR(200);
Drop Age Column
ALTER TABLE Employees
DROP COLUMN age;
Rename Hire Date
ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;
Rename Tables
RENAME TABLE Departments TO Departments_Info;

RENAME TABLE Location TO Locations;
🔐 Data Integrity Rules

The following rules are implemented:

Every department must have a unique ID.
Department names cannot be duplicated.
Department names cannot be NULL.
Location IDs are automatically generated.
Location names cannot be duplicated.
Location names cannot be NULL.
Every employee must have a unique employee ID.
Employee names are mandatory.
Gender accepts only M or F.
Employee age must be 18 or above.
Hire date automatically uses the current date when no date is provided.
Employee department IDs must exist in the Departments table.
Employee location IDs must exist in the Location table.
📁 Project Folder Structure
Employee-Database-MySQL/
│
├── README.md
│
├── SQL/
│   ├── 01_DDL_Commands.sql
│   └── 02_Constraints.sql
│
└── Screenshots/
    ├── database_creation.png
    ├── table_creation.png
    ├── relationships.png
    └── constraints.png
▶️ How to Run the Project
Step 1 — Install MySQL

Install MySQL Server and MySQL Workbench.

Step 2 — Open MySQL Workbench

Open MySQL Workbench and connect to your MySQL server.

Step 3 — Open the SQL Script

Open the .sql file from the project repository.

Step 4 — Execute the DDL Commands

Run the database and table creation commands.

Step 5 — Execute the Constraints Script

Run the constraint implementation script to recreate the database with the required constraints.

Step 6 — Verify the Database

Use:

SHOW DATABASES;

USE employee;

SHOW TABLES;

To verify table structures:

DESC Departments;

DESC Location;

DESC Employees;
🧪 Constraint Testing

The constraints can be tested using invalid records.

Test 1 — Duplicate Department
INSERT INTO Departments
VALUES (1, 'IT');

INSERT INTO Departments
VALUES (2, 'IT');

The second statement should fail because department_name is UNIQUE.

Test 2 — NULL Employee Name
INSERT INTO Employees
(employee_id, employee_name, gender, age)
VALUES
(101, NULL, 'M', 25);

This should fail because employee_name is NOT NULL.

Test 3 — Invalid Gender
INSERT INTO Employees
(employee_id, employee_name, gender, age)
VALUES
(102, 'John', 'X', 25);

This should fail because gender is restricted to M or F.

Test 4 — Age Below 18
INSERT INTO Employees
(employee_id, employee_name, gender, age)
VALUES
(103, 'David', 'M', 17);

This should fail because the employee age must be at least 18.

💡 Key Learning Outcomes

Through this project, I gained practical experience in:

MySQL database creation
Relational database design
Table creation
DDL commands
Primary and foreign keys
Data integrity
Table alteration
Table renaming
Table truncation
Database and table deletion
Constraint implementation
One-to-many table relationships
MySQL Workbench
🚀 Future Enhancements

This project can be extended by adding:

Employee attendance management
Employee performance tracking
Payroll management
Leave management
Employee contact information
Manager and reporting hierarchy
SQL queries for employee analytics
Views and stored procedures
Triggers
Power BI dashboard for employee analyti


Skills Demonstrated

MySQL SQL Database Design DDL Data Modeling Data Integrity Primary Key Foreign Key Constraints

⭐ Project Summary

This project demonstrates how to build a structured Employee Database Management System using MySQL DDL commands and constraints.

It provides practical experience in database creation, table management, relationships, and enforcing data integrity rules, making it a useful foundational SQL project for a Data Analyst / Business Analyst portfolio.
