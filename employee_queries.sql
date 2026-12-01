-- =====================================================
-- MySQL Assignment 2 - Querying Data
-- (Run employee_data.sql first to load the data)
-- =====================================================

USE employee;

-- -----------------------------------------------------
-- 1. Distinct Values
-- -----------------------------------------------------
SELECT DISTINCT salary
FROM employees;

-- -----------------------------------------------------
-- 2. Alias (AS)
-- -----------------------------------------------------
SELECT age AS Employee_Age,
       salary AS Employee_Salary
FROM employees;

-- -----------------------------------------------------
-- 3. WHERE Clause & Operators
-- -----------------------------------------------------
-- Salary above 50000 and hired before 2016-01-01
SELECT *
FROM employees
WHERE salary > 50000
  AND hire_date < '2016-01-01';

-- Find the employee with a missing designation
SELECT *
FROM employees
WHERE designation IS NULL;

-- Fill the missing designation with 'Data Scientist'
SET SQL_SAFE_UPDATES = 0;

UPDATE employees
SET designation = 'Data Scientist'
WHERE designation IS NULL;

-- -----------------------------------------------------
-- 4. ORDER BY
-- -----------------------------------------------------
SELECT *
FROM employees
ORDER BY department_id ASC, salary DESC;

-- -----------------------------------------------------
-- 5. LIMIT
-- -----------------------------------------------------
SELECT *
FROM employees
WHERE YEAR(hire_date) = 2018
ORDER BY hire_date ASC
LIMIT 5;

-- -----------------------------------------------------
-- 6. Aggregate Functions
-- -----------------------------------------------------
-- Sum of all salaries in the Finance department
SELECT SUM(salary) AS Total_Finance_Salary
FROM employees
WHERE department_id = 7;

-- Minimum age among all employees
SELECT MIN(age) AS Minimum_Age
FROM employees;

-- -----------------------------------------------------
-- 7. GROUP BY
-- -----------------------------------------------------
-- Maximum salary for each location
SELECT location_id, MAX(salary) AS Max_Salary
FROM employees
GROUP BY location_id;

-- Average salary for each designation containing 'Analyst'
SELECT designation, AVG(salary) AS Average_Salary
FROM employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;

-- -----------------------------------------------------
-- 8. HAVING
-- -----------------------------------------------------
-- Departments with less than 3 employees
SELECT department_id, COUNT(*) AS Employee_Count
FROM employees
GROUP BY department_id
HAVING COUNT(*) < 3;

-- Locations with female employees whose average age is below 30
SELECT location_id, AVG(age) AS Average_Age
FROM employees
WHERE gender = 'F'
GROUP BY location_id
HAVING AVG(age) < 30;

-- -----------------------------------------------------
-- 9. Inner Join
-- -----------------------------------------------------
SELECT e.employee_name,
       e.designation,
       d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id;

-- -----------------------------------------------------
-- 10. Left Join
-- -----------------------------------------------------
SELECT d.department_id,
       d.department_name,
       COUNT(e.employee_id) AS Total_Employees
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- -----------------------------------------------------
-- 11. Right Join
-- -----------------------------------------------------
SELECT l.location_id,
       l.location,
       e.employee_name
FROM employees e
RIGHT JOIN location l
    ON e.location_id = l.location_id;