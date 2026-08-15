CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);
CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100)
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    gender CHAR(1),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    salary DECIMAL(10,2),
    department_id INT,
    location_id INT,
    
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),
        
    FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);
select*from Departments;
select*from Location;
select*from Employees;
#Add email column
ALTER TABLE Employees
ADD COLUMN email VARCHAR(150);

#modify the data type of the "designation" column in the Employees table
ALTER TABLE Employees
MODIFY COLUMN designation VARCHAR(200);

#drop the “age” column from the Employees table.
ALTER TABLE Employees
DROP COLUMN age;
#Rename the “hire_date” column to “date_of_joining”.
ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;


#Rename Departments
RENAME TABLE Departments TO Departments_Info;
#Rename Location
RENAME TABLE Location TO Locations;
select*from Locations;
#Truncate Employees
TRUNCATE TABLE Employees;


#Drop Employees table
DROP TABLE Employees;

#drop the database
DROP DATABASE employee;
# Recreate the database


DROP DATABASE IF EXISTS employee;


CREATE DATABASE employee;


USE employee;
#Departments table with constraints
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
#Locations table with constraints
CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL UNIQUE
);
#. Employees table with constraints

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F')),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(200),
    salary DECIMAL(10,2),
    department_id INT,
    location_id INT,

    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);