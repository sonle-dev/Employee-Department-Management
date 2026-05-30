CREATE DATABASE EmployeeDepartmentDB;
CREATE SCHEMA company;

CREATE TABLE company.departments
(
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE company.employees
(
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    department_id INT,
    salary NUMERIC(10,2) NOT NULL,
    CONSTRAINT fk_employees_departments FOREIGN KEY(department_id) references company.departments(id)
);

INSERT INTO company.departments
(
    name
)
VALUES
    ('IT'),
    ('HR'),
    ('Accounting'),
    ('Marketing'),
    ('Sales');

INSERT INTO company.employees
(
    full_name,
    department_id,
    salary
)
VALUES
    ('Nguyễn Văn An', 1, 15000000),
    ('Trần Thị Bình', 1, 18000000),
    ('Lê Văn Cường', 2, 9000000),
    ('Phạm Thị Dung', 3, 12000000),
    ('Hoàng Văn Nam', 3, 14000000);

SELECT
    id,
    name
FROM company.departments;

SELECT
    id,
    full_name,
    department_id,
    salary
FROM company.employees;

SELECT
    e.id AS employee_id,
    e.full_name AS employee_name,
    d.name AS department_name,
    e.salary AS salary
FROM company.employees AS e
         INNER JOIN company.departments AS d ON e.department_id = d.id
ORDER BY
    e.id ASC;


SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM company.departments AS d
         INNER JOIN company.employees AS e ON d.id = e.department_id
GROUP BY
    d.id,
    d.name
ORDER BY
    avg_salary DESC;


SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM company.departments AS d
         INNER JOIN company.employees AS e ON d.id = e.department_id
GROUP BY
    d.id,
    d.name
HAVING
    AVG(e.salary) > 10000000
ORDER BY
    avg_salary DESC;

SELECT
    d.id AS department_id,
    d.name AS department_name
FROM company.departments AS d
         LEFT JOIN company.employees AS e ON d.id = e.department_id
WHERE
    e.id IS NULL;