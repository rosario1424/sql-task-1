-- SQL TASK WITH QUESTIONS AND QUERIES --

-- CUSTOMERS TABLE
Q: Create a table for customers with id, name, email, and address.
--OUERIES :
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255)
);

-- ORDERS TABLE
Q: Create a table for orders with id, customer_id, order_date, and total_amount.
--QUERIES :
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- PRODUCTS TABLE
Q: Create a table for products with id, name, price, and description.
--QUERIES :
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2),
    description TEXT
);

--QUESTIONS :
1. Retrieve all customers who have placed an order in the last 30 days.

--QUERIES :
SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;


2: Get the total amount of all orders placed by each customer.
--QUERIES :
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name;

3. Update the price of Product C to 45.00.
--QUERIES :
UPDATE products
SET price = 45.00
WHERE name = 'Product C';

4. Add a new column discount to the products table.
--QUERIES :
ALTER TABLE products ADD COLUMN discount DECIMAL(5,2) DEFAULT 0.00;

5. Retrieve the top 3 products with the highest price.
--QUERIES :
SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 3;

6. Get the names of customers who have ordered Product A.
--QUERIES :
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

7. Join the orders and customers tables to retrieve the customers name and order date for each order.
--QUERIES ;
SELECT c.name, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.id;

8. Retrieve the orders with a total amount greater than 150.00.
--QUERIES :
SELECT *
FROM orders
WHERE total_amount > 150.00;

9. Normalize the database by creating a separate table for order items and updating the orders table to reference it.
--QUERIES :
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Sample query after normalization
SELECT  
    o.id AS order_id,
    c.name AS customer_name,
    o.order_date,
    SUM(oi.quantity * p.price) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY o.id, c.name, o.order_date;

10. Retrieve the average total of all orders.
--QUERIES :
SELECT AVG(total_amount) AS avg_order_total
FROM orders;

