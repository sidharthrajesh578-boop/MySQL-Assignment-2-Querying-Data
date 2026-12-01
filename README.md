# MySQL-Assignment-2-Querying-Data
This assignment focuses on querying data from the Employee database in MySQL. The database has three related tables: departments, location, and employees, and it is loaded with sample data of 30 employees across 13 departments and 4 locations. The goal is to practise retrieving, filtering, sorting, grouping, and combining data using SELECT queries.

The first part covers basic queries. DISTINCT is used to get unique salary values, and aliases (AS) rename the age and salary columns to Employee_Age and Employee_Salary in the output. The WHERE clause with the AND operator is used to find employees earning more than 50000 who were hired before 2016-01-01. The IS NULL condition finds the employee with a missing designation, and an UPDATE statement fills it with "Data Scientist".

The second part covers sorting and grouping. ORDER BY sorts employees by department ID in ascending order and salary in descending order. LIMIT displays the first 5 employees hired in 2018. Aggregate functions calculate the total salary of the Finance department and the minimum age among all employees. GROUP BY finds the maximum salary for each location and the average salary for designations containing the word "Analyst". HAVING then filters groups, finding departments with fewer than 3 employees and locations where female employees have an average age below 30.

The third part covers joins. INNER JOIN lists employee names, designations, and department names. LEFT JOIN lists all departments with their total number of employees, including departments with none. RIGHT JOIN lists all locations with the names of their employees, showing NULL where a location has no employees.

The assignment was completed and tested in MySQL Workbench using MySQL 8.0, and all queries are saved in a single SQL file.
