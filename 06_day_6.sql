-- 1- write a query to print emp name , their manager name and diffrence in their age (in days) 
-- for employees whose year of birth is before their managers year of birth

SELECT * FROM employee;

SELECT e.emp_name, m.emp_name, DATEDIFF(Day,e.dob,m.dob) AS 'diff_in_age(days)'
FROM employee e
INNER JOIN employee m
ON e.emp_id = m.manager_id
WHERE e.dob < m.dob;

SELECT e.emp_name, m.emp_name, DATEDIFF(Day,e.dob,m.dob) AS 'diff_in_age(days)'
FROM employee e
INNER JOIN employee m
ON e.emp_id = m.manager_id
WHERE DATEPART(YEAR,e.dob) < DATEPART(YEAR,m.dob);

-- 2- write a query to find subcategories who never had any return orders in the month of november (irrespective of years)
SELECT * FROM orders;
SELECT * FROM returns;

SELECT o.sub_category
FROM orders o
LEFT JOIN returns r
ON o.order_id = r.order_id
WHERE DATEPART(MONTH,order_date)=11
GROUP BY o.sub_category
HAVING COUNT(r.order_id)=0;

-- 3- orders table can have multiple rows for a particular order_id when customers buys more than 1 product in an order.
-- write a query to find order ids where there is only 1 product bought by the customer.
SELECT * FROM orders ORDER BY customer_name;

SELECT order_id
FROM orders
GROUP BY order_id
HAVING COUNT(order_id) = 1
ORDER BY order_id;

SELECT order_id, MAX(customer_name) AS customer_name
FROM orders
GROUP BY order_id
HAVING COUNT(order_id) = 1
ORDER BY order_id;

SELECT order_id, customer_name
FROM orders
GROUP BY order_id, customer_name
HAVING COUNT(order_id) = 1
ORDER BY order_id;

-- 4- write a query to print manager names along with the comma separated list(order by emp salary) of all employees directly reporting to him.
SELECT * FROM employee;

SELECT m.emp_name AS manager_name , STRING_AGG(e.emp_name,',') AS emp_list
FROM employee m
INNER JOIN employee e
ON m.emp_id = e.manager_id
GROUP BY m.emp_name;

select e2.emp_name as manager_name , string_agg(e1.emp_name,',') as emp_list
from employee e1
inner join employee e2 on e1.manager_id=e2.emp_id
group by e2.emp_name

-- 5- write a query to get number of business days between order_date and ship_date (exclude weekends).
-- Assume that all order date and ship date are on weekdays only
SELECT * FROM orders;

SELECT order_id,order_date,ship_date,
DATEDIFF(DAY,order_date,ship_date) AS number_of_days, 
DATEDIFF(WEEK,order_date,ship_date) AS number_of_Weeks,
DATENAME(WEEKDAY,order_date) AS order_day,
DATENAME(WEEKDAY,ship_date) AS ship_day,
DATEDIFF(DAY,order_date,ship_date) - 2*DATEDIFF(WEEK,order_date,ship_date) AS number_of_business_days
FROM orders;

-- 6- write a query to print 3 columns : category, total_sales and (total sales of returned orders)
SELECT * FROM orders;
SELECT * FROM returns;

SELECT category, SUM(sales) AS total_sales
FROM orders
GROUP BY category
ORDER BY SUM(sales);

SELECT o.category, SUM(o.sales) AS total_sales,
SUM(CASE WHEN r.order_id IS NOT NULL THEN sales END) AS total_sales_of_return_orders
FROM orders o
LEFT JOIN returns r
ON o.order_id = r.order_id
GROUP BY category;

-- 7- write a query to print below 3 columns
-- category, total_sales_2019(sales in year 2019), total_sales_2020(sales in year 2020)
SELECT * FROM orders;

SELECT category, 
SUM(CASE WHEN DATEPART(YEAR,order_date) = 2019 THEN sales END) AS total_sales_2019,
SUM(CASE WHEN DATEPART(YEAR,order_date) = 2020 THEN sales END) AS total_sales_2020
FROM orders
GROUP BY category;

-- 8- write a query print top 5 cities in west region by average no of days between order date and ship date.

SELECT * FROM orders;

SELECT TOP 5 city, AVG(DATEDIFF(DAY,order_date,ship_date)) AS avg_days
FROM orders
WHERE region = 'West'
GROUP BY city
ORDER BY avg_days DESC;

-- 9- write a query to print emp name, manager name and senior manager name (senior manager is manager's manager)

SELECT * FROM employee;

SELECT e.emp_name AS emp_name, m.emp_name AS manager_name, s.emp_name AS senior_manager_name
FROM employee e
INNER JOIN employee m
ON e.manager_id = m.emp_id
INNER JOIN employee s
ON m.manager_id = s.emp_id;
