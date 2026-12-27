create table employee(
    emp_id int,
    emp_name varchar(20),
    dept_id int,
    salary int,
    manager_id int,
    emp_age int
);


insert into employee values(1,'Ankit',100,10000,4,39);
insert into employee values(2,'Mohit',100,15000,5,48);
insert into employee values(3,'Vikas',100,10000,4,37);
insert into employee values(4,'Rohit',100,5000,2,16);
insert into employee values(5,'Mudit',200,12000,6,55);
insert into employee values(6,'Agam',200,12000,2,14);
insert into employee values(7,'Sanjay',200,9000,2,13);
insert into employee values(8,'Ashish',200,5000,2,12);
insert into employee values(9,'Mukesh',300,6000,6,51);
insert into employee values(10,'Rakesh',500,7000,6,50);

select * from employee;

create table dept(
    dep_id int,
    dep_name varchar(20)
);
insert into dept values(100,'Analytics');
insert into dept values(200,'IT');
insert into dept values(300,'HR');
insert into dept values(400,'Text Analytics');

select * from dept;

SELECT * FROM orders;
SELECT * FROM returns;

-- 1- write a query to get region wise count of return orders
SELECT o.region, COUNT(DISTINCT o.order_id) AS no_of_return_orders
FROM orders o
INNER JOIN returns r
ON o.order_id = r.order_id
GROUP BY o.region;

-- 2- write a query to get category wise sales of orders that were not returned
SELECT o.category, SUM(o.sales) AS total_sales
FROM orders o
LEFT JOIN returns r
ON o.order_id = r.order_id
WHERE r.order_id IS NULL
GROUP BY o.category;

-- 3- write a query to print department name and average salary of employees in that department
select * from employee;
select * from dept;

SELECT d.dep_name, AVG(e.salary) AS avg_salary
FROM employee e
INNER JOIN dept d
ON e.dept_id = d.dep_id
GROUP BY d.dep_name;

-- 4- write a query to print dep names where none of the emplyees have same salary.
SELECT d.dep_name
FROM dept d
INNER JOIN employee e
ON d.dep_id = e.dept_id
GROUP BY d.dep_name
HAVING COUNT(e.emp_id) = COUNT(DISTINCT e.salary);

-- 5- write a query to print sub categories where we have all 3 kinds of returns (others,bad quality,wrong items)
SELECT o.sub_category
FROM orders o
INNER JOIN returns r
ON o.order_id = r.order_id
GROUP BY o.sub_category
HAVING COUNT(DISTINCT r.return_reason) = 3;

-- 6- write a query to find cities where not even a single order was returned.
SELECT * FROM orders;
SELECT * FROM returns;

SELECT o.city
FROM orders o
LEFT JOIN returns r
ON o.order_id = r.order_id
GROUP BY o.city
HAVING COUNT(r.return_reason) = 0;

-- 7- write a query to find top 3 subcategories by sales of returned orders in east region
SELECT * FROM orders;
SELECT * FROM returns;

SELECT TOP 3 o.sub_category, SUM(o.sales) AS return_sales
FROM orders o
INNER JOIN returns r
ON o.order_id = r.order_id
WHERE o.region = 'East'
GROUP BY o.sub_category
ORDER BY return_sales DESC;

-- 8- write a query to print dep name for which there is no employee
select * from employee;
select * from dept;

SELECT d.dep_name
FROM dept d
LEFT JOIN employee e
ON d.dep_id = e.dept_id
WHERE e.emp_id IS NULL;

SELECT d.dep_name
FROM dept d
LEFT JOIN employee e
ON d.dep_id = e.dept_id
GROUP BY d.dep_name
HAVING COUNT(e.emp_id) = 0;

-- 9- write a query to print employees name for dep id is not avaiable in dept table
select * from employee;
select * from dept;

SELECT e.emp_name
FROM employee e
LEFT JOIN dept d
ON e.dept_id = d. dep_id
WHERE d.dep_id IS NULL;
