-- Run below table script to create icc_world_cup table:

create table icc_world_cup
(
Team_1 Varchar(20),
Team_2 Varchar(20),
Winner Varchar(20)
);
INSERT INTO icc_world_cup values('India','SL','India');
INSERT INTO icc_world_cup values('SL','Aus','Aus');
INSERT INTO icc_world_cup values('SA','Eng','Eng');
INSERT INTO icc_world_cup values('Eng','NZ','NZ');
INSERT INTO icc_world_cup values('Aus','India','India');

-- 1- write a query to produce below output from icc_world_cup table.
-- team_name, no_of_matches_played , no_of_wins , no_of_losses

SELECT * FROM icc_world_cup;

WITH all_teams AS
	(SELECT Team_1 AS team_name, CASE WHEN Team_1 = Winner THEN 1 ELSE 0 END AS win_flag FROM icc_world_cup
	UNION ALL
	SELECT Team_2 AS team_name, CASE WHEN Team_2 = Winner THEN 1 ELSE 0 END AS win_flag FROM icc_world_cup)
SELECT team_name, COUNT(1) AS no_of_matches_played, SUM(win_flag) AS no_of_wins, COUNT(1) - SUM(win_flag) AS no_of_losses
FROM all_teams
GROUP BY team_name;

-- 2- write a query to print first name and last name of a customer using orders table(everything after first space can be considered as last name)
-- customer_name, first_name,last_name

SELECT * FROM orders;

SELECT customer_name,
	TRIM(SUBSTRING(customer_name,1,CHARINDEX(' ',customer_name))) as first_name,
	SUBSTRING(customer_name,CHARINDEX(' ',customer_name)+1,LEN(customer_name)-CHARINDEX(' ',customer_name)+1) as second_name
FROM orders;

SELECT customer_name,
	CHARINDEX(' ',customer_name) as first_name
FROM orders;

SELECT customer_name,
	SUBSTRING(customer_name,1,CHARINDEX(' ',customer_name)) as first_name
FROM orders;

SELECT customer_name,
	TRIM(SUBSTRING(customer_name,1,CHARINDEX(' ',customer_name))) as first_name
FROM orders;

-- Run below script to create drivers table:

create table drivers(id varchar(10), start_time time, end_time time, start_loc varchar(10), end_loc varchar(10));
insert into drivers values('dri_1', '09:00', '09:30', 'a','b'),('dri_1', '09:30', '10:30', 'b','c'),('dri_1','11:00','11:30', 'd','e');
insert into drivers values('dri_1', '12:00', '12:30', 'f','g'),('dri_1', '13:30', '14:30', 'c','h');
insert into drivers values('dri_2', '12:15', '12:30', 'f','g'),('dri_2', '13:30', '14:30', 'c','h');

-- 3- write a query to print below output using drivers table. Profit rides are the no of rides where end location of a ride is same as start location of immediate next ride for a driver
-- id, total_rides , profit_rides
-- dri_1,5,1
-- dri_2,2,0

SELECT * FROM drivers;

--lead function window
SELECT id,
	COUNT(1) AS total_rides,
	SUM(CASE WHEN end_loc = next_start_loc THEN 1 ELSE 0 END) AS profit_rides
FROM (
	SELECT *,
		LEAD(start_loc,1) OVER(PARTITION BY id ORDER BY start_time ASC) AS next_start_loc
	FROM drivers) A
GROUP BY id;

SELECT *,
	LEAD(start_loc,1) OVER(PARTITION BY id ORDER BY start_time ASC) AS next_start_location
FROM drivers;

--self join
WITH rides AS (
SELECT *,ROW_NUMBER() OVER(PARTITION BY id ORDER BY start_time ASC) AS rn
FROM drivers)
SELECT r1.id , COUNT(1) total_rides, COUNT(r2.id) AS profit_rides
FROM rides r1
LEFT JOIN rides r2
ON r1.id=r2.id AND r1.end_loc=r2.start_loc AND r1.rn+1=r2.rn
GROUP BY r1.id;

-- 4- write a query to print customer name and no of occurence of character 'n' in the customer name.
-- customer_name , count_of_occurence_of_n

SELECT customer_name,
	LEN(customer_name) - LEN(REPLACE(LOWER(customer_name),'n','')) AS count_of_occurence_of_n
FROM orders;

/* 5-write a query to print below output from orders data. example output
hierarchy type,hierarchy name ,total_sales_in_west_region,total_sales_in_east_region
category , Technology, ,
category, Furniture, ,
category, Office Supplies, ,
sub_category, Art , ,
sub_category, Furnishings, ,
--and so on all the category ,subcategory and ship_mode hierarchies */

SELECT * FROM orders;

SELECT 'category' AS hierarchy_type,
	category AS hierarchy_name,
	SUM(CASE WHEN region = 'West' THEN sales END) AS total_sales_in_west_region,
	SUM(CASE WHEN region = 'East' THEN sales END) AS total_sales_in_east_region
FROM orders
GROUP BY category
UNION ALL
SELECT 'sub_category',
	sub_category,
	SUM(CASE WHEN region = 'West' THEN sales END) AS total_sales_in_west_region,
	SUM(CASE WHEN region = 'East' THEN sales END) AS total_sales_in_east_region
FROM orders
GROUP BY sub_category
UNION ALL
SELECT 'ship_mode',
	ship_mode,
	SUM(CASE WHEN region = 'West' THEN sales END) AS total_sales_in_west_region,
	SUM(CASE WHEN region = 'East' THEN sales END) AS total_sales_in_east_region
FROM orders
GROUP BY ship_mode;

-- 6- the first 2 characters of order_id represents the country of order placed . write a query to print total no of orders placed in each country
-- (an order can have 2 rows in the data when more than 1 item was purchased in the order but it should be considered as 1 order)

SELECT * FROM orders;

SELECT LEFT(order_id,2) AS country,
	COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY LEFT(order_id,2);
