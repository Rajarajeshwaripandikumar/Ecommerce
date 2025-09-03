-- ========================================================
-- 1. Create the Database
-- ========================================================
CREATE DATABASE Ecommerce;
USE Ecommerce;

-- ========================================================
-- 2. Create Tables
-- ========================================================

-- Customers table: stores customer details
CREATE TABLE IF NOT EXISTS customers (
    id INT AUTO_INCREMENT PRIMARY KEY,       
    name VARCHAR(100) NOT NULL,              
    email VARCHAR(100) UNIQUE NOT NULL,      
    address VARCHAR(255)                     
);

-- Products table: stores product details
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,       
    name VARCHAR(100) NOT NULL,              
    price DECIMAL(10,2) NOT NULL,            
    description TEXT                         
);

-- Orders table: stores orders placed by customers
CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,       
    customer_id INT NOT NULL,             
    order_date DATE NOT NULL,              
    total_amount DECIMAL(10,2) NOT NULL,     
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- ========================================================
-- 3. Insert Sample Data
-- ========================================================

-- Insert 4 customers
INSERT INTO customers (name, email, address) VALUES
('PANDY', 'pandy@example.com', 'Chennai'),
('RAJY', 'rajy@example.com', 'Bangalore'),
('TEJU', 'teju@example.com', 'Hyderabad'),
('PERUMAL', 'perumal@example.com', 'Coimbatore');

-- Insert products
INSERT INTO products (name, price, description) VALUES
('Product A', 25.00, 'Description of Product A'),
('Product B', 35.00, 'Description of Product B'),
('Product C', 40.00, 'Description of Product C'),
('Product D', 60.00, 'Description of Product D');

-- Insert orders (link to customers by id 1–4)
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 5 DAY, 100.00),   -- PANDY ordered recently
(2, CURDATE() - INTERVAL 15 DAY, 200.00),  -- RAJY ordered recently
(3, CURDATE() - INTERVAL 35 DAY, 150.00),  -- TEJU ordered 35 days ago
(4, CURDATE() - INTERVAL 2 DAY, 300.00);   -- PERUMAL ordered recently

-- ========================================================
-- 4. Queries
-- ========================================================

-- 1. Retrieve all customers who placed an order in the last 30 days
SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

-- 2. Get the total amount of all orders placed by each customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name;

-- 3. Update the price of Product C to 45.00 (using id for safe updates)
UPDATE products
SET price = 45.00
WHERE id = (SELECT id FROM (SELECT id FROM products WHERE name = 'Product C') AS t);

-- 4. Add a new column discount to the products table
ALTER TABLE products
ADD COLUMN discount DECIMAL(5,2) DEFAULT 0;

-- 5. Retrieve the top 3 products with the highest price
SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

-- 6. Get the names of customers who ordered Product A
-- (requires normalized order_items table, see below)

-- 7. Join orders and customers to show customer name + order date
SELECT c.name AS customer_name, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- 8. Retrieve orders with total amount greater than 150.00
SELECT *
FROM orders
WHERE total_amount > 150.00;

-- ========================================================
-- 5. Normalization: Order Items
-- ========================================================

-- Create order_items table to link orders with products
CREATE TABLE IF NOT EXISTS order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Insert order items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),  -- PANDY ordered 2 of Product A
(2, 2, 1),  -- RAJY ordered 1 of Product B
(2, 3, 1),  -- RAJY also ordered 1 of Product C
(3, 4, 2),  -- TEJU ordered 2 of Product D
(4, 1, 3);  -- PERUMAL ordered 3 of Product A

-- Now we can query customers who ordered Product A
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

-- 10. Retrieve the average total of all orders
SELECT AVG(total_amount) AS avg_order_total
FROM orders;
