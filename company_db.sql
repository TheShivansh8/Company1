-- ER Model SQL for company_db

DROP DATABASE IF EXISTS company_db;
CREATE DATABASE company_db;
USE company_db;

CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    gender CHAR(1),
    salary DECIMAL(10,2),
    hire_date DATE,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE project (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    dept_id INT,
    start_date DATE,
    budget DECIMAL(12,2),
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO department VALUES
(1, 'IT', 'New York'),
(2, 'HR', 'Chicago'),
(3, 'Finance', 'Dallas'),
(4, 'Marketing', 'Boston');

INSERT INTO employee VALUES
(101, 'Amit', 'M', 65000, '2020-06-12', 1),
(102, 'Priya', 'F', 55000, '2021-03-15', 2),
(103, 'Rahul', 'M', 72000, '2019-11-01', 1),
(104, 'Sneha', 'F', 48000, '2022-01-20', 3),
(105, 'Arjun', 'M', 85000, '2018-07-30', 4);

INSERT INTO project VALUES
(201, 'Sync AI', 1, '2023-04-01', 120000),
(202, 'HR Automation', 2, '2022-10-10', 80000),
(203, 'Finance Tracker', 3, '2023-01-05', 95000),
(204, 'Ad Campaign', 4, '2023-06-15', 70000);
