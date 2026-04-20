SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
RIGHT JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE c.customer_id IS NULL 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
LEFT JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE c.customer_id IS NULL 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
FULL OUTER JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE c.customer_id IS NULL 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
RIGHT JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IN (SELECT customer_id FROM customers)) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
LEFT JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IN (SELECT customer_id FROM customers)) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
FULL OUTER JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IN (SELECT customer_id FROM customers)) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
RIGHT JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IS NOT NULL) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
LEFT JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IS NOT NULL) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
FULL OUTER JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IS NOT NULL) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
RIGHT JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IN (SELECT customer_id FROM customers WHERE customer_name IS NOT NULL)) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
LEFT JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IN (SELECT customer_id FROM customers WHERE customer_name IS NOT NULL)) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
FULL OUTER JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IN (SELECT customer_id FROM customers WHERE customer_name IS NOT NULL)) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
RIGHT JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IS NOT NULL AND customer_name IS NOT NULL) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
LEFT JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IS NOT NULL AND customer_name IS NOT NULL) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
FULL OUTER JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IS NOT NULL AND customer_name IS NOT NULL) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
RIGHT JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IN (SELECT customer_id FROM customers WHERE customer_name IS NOT NULL AND customer_id IS NOT NULL)) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
LEFT JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IN (SELECT customer_id FROM customers WHERE customer_name IS NOT NULL AND customer_id IS NOT NULL)) 

UNION ALL 

SELECT o.order_id, o.customer_id, c.customer_name 
FROM orders o 
FULL OUTER JOIN customers c 
ON o.customer_id = c.customer_id 
WHERE o.order_id NOT IN (SELECT order_id FROM orders WHERE customer_id IN (SELECT customer_id FROM customers WHERE customer_name IS NOT NULL AND customer_id IS NOT NULL))