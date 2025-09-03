📦 E-commerce SQL Database Project
------------------------------------------
📌 Overview

This project is a simple e-commerce database built using MySQL.
It demonstrates database design, data insertion, normalization, and common queries for managing an online store.

🗄️ Database Schema
---------------------
Customers
| Column  | Type         | Description                         |
| ------- | ------------ | ----------------------------------- |
| id      | INT (PK)     | Unique identifier for each customer |
| name    | VARCHAR(100) | Customer’s full name                |
| email   | VARCHAR(100) | Customer’s email (unique)           |
| address | VARCHAR(255) | Customer’s address                  |

Products
| Column      | Type          | Description                        |
| ----------- | ------------- | ---------------------------------- |
| id          | INT (PK)      | Unique identifier for each product |
| name        | VARCHAR(100)  | Product name                       |
| price       | DECIMAL(10,2) | Price of the product               |
| description | TEXT          | Product description                |
| discount    | DECIMAL(5,2)  | Discount applied (default = 0)     |

Orders
| Column      | Type     | Description                           |
| ----------- | -------- | ------------------------------------- |
| id          | INT (PK) | Unique identifier for each order item |
| order\_id   | INT (FK) | References orders(id)                 |
| product\_id | INT (FK) | References products(id)               |
| quantity    | INT      | Number of units ordered               |

Order_Items
| Column      | Type     | Description                           |
| ----------- | -------- | ------------------------------------- |
| id          | INT (PK) | Unique identifier for each order item |
| order\_id   | INT (FK) | References orders(id)                 |
| product\_id | INT (FK) | References products(id)               |
| quantity    | INT      | Number of units ordered               |


👥 Sample Data
-----------------
Customers
-------------------------------------------
PANDY

RAJY

TEJU

PERUMAL


Products
------------------------------------------------
Product A → 25.00

Product B → 35.00

Product C → 45.00

Product D → 60.00

Orders
----------------------------------------------
Customers placed orders within the last 40 days.

Orders contain multiple products (via order_items).

🚀 How to Run
--------------
Install MySQL (or use MySQL Workbench).

Copy the SQL script into a .sql file (e.g., Ecommerce.sql).

Run in Workbench or via command line:
-
mysql -u root -p < Ecommerce.sql

Verify with:
-
USE Ecommerce;

SHOW TABLES;

✅ Expected Outputs
-

Customers with orders in last 30 days → PANDY, RAJY, PERUMAL

Customers who ordered Product A → PANDY, PERUMAL

Average order total → 187.50
order_items

