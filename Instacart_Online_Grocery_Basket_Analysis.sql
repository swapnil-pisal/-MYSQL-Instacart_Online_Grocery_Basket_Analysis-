-- MySQL Major Assessment 

-- Create the Database
CREATE DATABASE Online_Grocery_Basket_Analysis; 

-- Use the Database
USE Online_Grocery_Basket_Analysis;



SELECT * FROM products;
-- SECTION A 

-- 1. Create a table named product_backup with the same structure as products. 
CREATE TABLE product_backup(
product_id INT,
product_name VARCHAR(100),
aisle_id INT,
department_id INT);


-- 2. Insert 3 manual records into product_backup. 
INSERT INTO product_backup VALUES
(1,"Pizza",12,2),
(1,"Pizza",12,2),
(1,"Pizza",12,2);


-- 3. Update product_name by appending '_new' where department_id = 1.
UPDATE products SET product_name="Mango_plaver" WHERE department_id=1;


-- 4. Delete products where product_id > 50000. 

DELETE FROM products WHERE product_id > 50000;


-- 5. Select all orders placed on order_dow between 1 and 3.
SELECT * FROM orders
WHERE order_dow > 1 AND order_dow < 3;


-- 6. Retrieve products where product_name LIKE 'A%'. 
SELECT * FROM products
WHERE product_name = "A%";


-- 7. Display orders where order_hour_of_day NOT IN (0,1,2,3). 
SELECT * FROM orders
ORDER BY order_hour_of_day;


-- 8. Retrieve top 15 products based on product_id using LIMIT.
SELECT product_id,product_name 
FROM products
LIMIT 15;


-- 9. Show: 

-- ○ MIN(order_hour_of_day)
SELECT MIN(order_hour_of_day) FROM orders;


-- ○ MAX(order_hour_of_day)
SELECT MAX(order_hour_of_day) FROM orders;

-- ○ AVG(order_hour_of_day) 
SELECT AVG(order_hour_of_day) FROM orders;

-- ○ COUNT(order_id) 
SELECT COUNT(order_id) FROM orders;

-- ○ SUM(days_since_prior_order)
SELECT SUM(days_since_prior_order) FROM orders;


-- 10. Display orders where days_since_prior_order BETWEEN 5 AND 10. 
SELECT * FROM orders
WHERE days_since_prior_order > 5 AND days_since_prior_order < 10
ORDER BY days_since_prior_order;


-- SECTION B 

-- 11. Count total number of products in each department. 
SELECT 
d.department,
COUNT(*) AS total_number_of_products
FROM departments AS d
JOIN products AS p
ON d.department_id = p.department_id
GROUP BY d.department
ORDER BY total_number_of_products DESC;


-- 12. Count number of products in each aisle. 
SELECT 
a.aisle,
COUNT(*) AS total_number_of_products
FROM aisles AS a
JOIN products AS p
ON a.aisle_id = p.aisle_id
GROUP BY a.aisle
ORDER BY total_number_of_products DESC;


-- 13. Show total number of orders per user. 
SELECT 
o.user_id,
COUNT(*) AS total_number_of_orders 
FROM orders AS o
JOIN order_products__train AS t
ON o.order_id = t.order_id
GROUP BY o.user_id
ORDER BY total_number_of_orders DESC;

-- 14. Display departments having more than 500 products using GROUP BY and HAVING.
SELECT 
d.department,
COUNT(p.product_name) AS total_product
FROM departments AS d
JOIN products AS p
ON d.department_id = p.department_id 
GROUP BY d.department
HAVING total_product > 500
ORDER BY total_product DESC;


-- 15. Show average days_since_prior_order grouped by user_id. 
SELECT 
days_since_prior_order,
AVG(user_id) AS average_user_id
FROM orders
GROUP BY days_since_prior_order
ORDER BY average_user_id;


-- 16. Display total reordered items per product. 
SELECT 
p.product_name,
COUNT(o.reordered) AS total_reordered_items
FROM products AS P
JOIN order_products__train AS o
ON p.product_id = o.product_id
GROUP BY p.product_name
ORDER BY total_reordered_items DESC;


-- 17. Show departments where total products count is greater than 1000.
SELECT 
d.department,
COUNT(p.product_name) AS total_product
FROM departments AS d
JOIN products AS p
ON d.department_id = p.department_id 
GROUP BY d.department
HAVING total_product > 1000
ORDER BY total_product DESC;



-- SECTION C 

-- 18. Display: product_name, aisle, department (Join products, aisles, departments). 
SELECT 
p.product_name,
a.aisle,
d.department
FROM aisles AS a
JOIN products AS p
ON a.aisle_id = p.aisle_id
JOIN departments AS d
ON d.department_id = p.department_id;


-- 19. Show order_id, user_id, product_name (Join orders and order_products and products).
SELECT
t.order_id,
o.user_id,
p.product_name
FROM orders AS o
JOIN order_products__train AS t
ON o.order_id = t.order_id
JOIN products AS p
ON t.product_id = p.product_id;


-- 20. Display department name and total number of products. 
SELECT 
d.department,
COUNT(p.product_name) AS total_number_of_product
FROM departments AS d
JOIN products AS p
ON d.department_id = p.department_id 
GROUP BY d.department
ORDER BY total_number_of_product DESC;


-- 21. Show all aisles even if they have no products (LEFT JOIN).
SELECT 
a.aisle,
p.product_name
FROM products AS p 
LEFT JOIN aisles AS a
ON a.aisle_id = p.aisle_id;


-- 22. Display user_id and total number of products purchased. 
SELECT 
o.user_id,
COUNT(p.product_name) AS total_number_of_products_purchased
FROM orders AS o
JOIN order_products__train AS t
ON o.order_id = t.order_id
JOIN products AS p
ON t.product_id = p.product_id
GROUP BY o.user_id
ORDER BY total_number_of_products_purchased DESC;


-- SECTION D 

-- 23. Show department name and total number of products ordered (based on order_products).
 SELECT 
d.department,
COUNT(p.product_name) AS total_number_of_products_ordered
FROM departments AS d
JOIN products AS p
ON d.department_id = p.department_id 
JOIN order_products__train AS t
ON p.product_id = t.product_id
GROUP BY d.department
ORDER BY total_number_of_products_ordered DESC;


-- 24. Display top 5 most ordered products based on total order count. 
SELECT 
p.product_name,
COUNT(t.order_id) AS total_orderd
FROM order_products__train AS t
JOIN products AS p
ON p.product_id = t.product_id
GROUP BY p.product_name
ORDER BY total_orderd DESC
LIMIT 5;


-- 25. Show department name and total reordered products. 
SELECT 
d.department,
COUNT(o.reordered) AS total_reordered_products
FROM departments AS d
JOIN products AS p
ON d.department_id = p.department_id
JOIN order_products__train AS o
ON p.product_id = o.product_id
GROUP BY d.department
ORDER BY total_reordered_products DESC;


-- 26. Display aisle name and total number of distinct products ordered.
SELECT 
a.aisle,
COUNT(p.product_name) AS total_number_of_distinct_products_ordered
FROM aisles AS a
JOIN products AS p
ON a.aisle_id = p.aisle_id
JOIN order_products__train AS o
ON p.product_id = o.product_id
GROUP BY a.aisle
ORDER BY total_number_of_distinct_products_ordered DESC;


-- 27. Show user_id and total reordered items by that user. 
SELECT 
o.user_id,
SUM(t.reordered) AS total_reordered
FROM order_products__train AS t
JOIN orders AS o
ON t.order_id = o.order_id
GROUP BY o.user_id
ORDER BY total_reordered DESC;


-- 28. Display department name and average number of products added per order. 
SELECT 
d.department,
AVG(t.order_id) AS average_number_of_products
FROM departments AS d
JOIN products AS p
ON d.department_id = p.department_id
JOIN order_products__train AS t
ON p.product_id = t.product_id
GROUP BY d.department
ORDER BY average_number_of_products DESC;


-- 29. Show the busiest hour of the day (highest number of orders).
SELECT 
p.product_name,
MAX(o.order_hour_of_day) AS highest_number_of_orders
FROM orders AS o
JOIN order_products__train AS t
ON o.order_id = t.order_id
JOIN products AS p
ON t.product_id = p.product_id
GROUP BY p.product_name
ORDER BY highest_number_of_orders DESC;


-- 31. Show user_id and total number of unique products purchased.
SELECT 
DISTINCT p.product_name,
o.user_id
FROM orders AS o
JOIN order_products__train AS t
ON o.order_id = t.order_id
JOIN products AS p
ON t.product_id = p.product_id
ORDER BY o.user_id DESC;



-- 32. Display top 3 departments generating maximum number of reordered items. 
SELECT 
d.department,
COUNT(t.reordered) AS number_of_reordered_items
FROM departments AS d
JOIN products AS p
ON d.department_id = p.department_id
JOIN order_products__train AS t
ON p.product_id = t.product_id
GROUP BY d.department
ORDER BY number_of_reordered_items DESC
LIMIT 3;

 

