-- 1. List all customers handled by employee "Ravi Kumar"
SELECT * FROM customers;
SELECT * FROM employees;
SELECT * FROM leads;

SELECT a.c_id, b.e_id, a.c_name FROM customers AS a
INNER JOIN leads AS b ON a.c_id = b.c_id
INNER JOIN employees AS c ON b.e_id = c.e_id
WHERE e_name = "Ravi Kumar";

-- 2. Count how many leads are in each status

SELECT * FROM leads;

SELECT l_status, count(*) AS Final_Call FROM leads GROUP BY l_status;

-- 3. Find products with value greater than ₹2000

SELECT * FROM products;

SELECT p_name FROM products WHERE p_value > 2000;

-- 4. Show all sales opportunities in 'Proposal Sent' stage

SELECT * FROM salesoppournities;

SELECT * FROM salesoppournities WHERE stage = "Proposal Sent";

-- 5. Get customers with more than one service request

SELECT * FROM customers;
SELECT * FROM services;

SELECT a.c_id, a.s_status FROM services AS a 
INNER JOIN customers AS b ON a.c_id = b.c_id;

-- 6. List all services handled by employee ID 10

SELECT * FROM employees;
SELECT * FROM services;

SELECT s_id, c_id, s_status FROM services WHERE e_id = 10;

-- 7. Show the most recent campaign launched

SELECT * FROM campaign;

SELECT * FROM campaign ORDER BY ca_start DESC LIMIT 1;

-- 8. Show the oldest campaign launched

SELECT * FROM campaign;

SELECT * FROM campaign ORDER BY ca_start ASC LIMIT 1;

-- 9. Find all employees who worked on leads created in July 2025

SELECT * FROM employees;
SELECT * FROM leads;

SELECT DISTINCT a.e_id, a.e_name FROM employees AS a
INNER JOIN leads AS b ON a.e_id = b.e_id
WHERE MONTH (b.l_created) = 7 AND YEAR (b.l_created) = 2025;

-- 10. Total value of sales opportunities per product

SELECT * FROM products;
SELECT * FROM salesoppournities;

SELECT p_id, sum(p_value) AS Total_Values FROM salesoppournities GROUP BY p_id;

-- 11. Get the average value of sales opportunities per stage--

SELECT * FROM salesoppournities;

SELECT stage, AVG(p_value) AS average_value FROM salesoppournities GROUP BY stage;

-- 12.List customers who participated in campaigns located in their city--

SELECT * FROM customers;
SELECT * FROM campaign;

SELECT c.c_id, c.c_name, c.c_address, ca.ca_place FROM customers AS c
INNER JOIN campaign AS ca ON c.c_address = ca.ca_place;

-- 13. Show the number of sales opportunities in each stage

SELECT * FROM salesoppournities;

SELECT stage,count(*) FROM salesoppournities GROUP BY stage;


SELECT c_name FROM customers 
UNION ALL
SELECT  c_id FROM leads;

SELECT e_name, e_role, 'Existing Workers' AS Label FROM employees 
WHERE e_id BETWEEN "5" AND "11"
UNION 
SELECT e_id, l_id, 'Experied Leads' AS Label FROM leads
WHERE c_id BETWEEN "5" AND "11";