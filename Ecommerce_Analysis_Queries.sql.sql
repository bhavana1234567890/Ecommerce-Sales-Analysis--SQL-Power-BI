CREATE DATABASE EcommerceDB;
USE EcommerceDB; 
SELECT DATABASE();
SHOW TABLES;
CREATE TABLE Categories( category_id INT PRIMARY KEY, category_name VARCHAR(20));
INSERT INTO Categories (category_id, category_name)
VALUES
(1, 'Electronics'),
(2, 'Fashion'),
(3, 'Home Appliances'),
(4, 'Books'),
(5, 'Beauty');
SELECT * FROM Categories;

CREATE TABLE Products( product_id INT PRIMARY KEY, product_name VARCHAR(20),category_id INT , price INT , FOREIGN KEY (category_id) REFERENCES Categories (category_id)) ;
INSERT INTO Products
(product_id, product_name, category_id, price)
VALUES
(101, 'Laptop', 1, 55000),
(102, 'Mouse', 1, 800),
(103, 'Keyboard', 1, 1500),
(104, 'T-Shirt', 2, 700),
(105, 'Jeans', 2, 1400),
(106, 'Mixer', 3, 3500),
(107, 'Novel', 4, 500),
(108, 'Face Wash', 5, 350);

 CREATE TABLE Customers( customer_id INT PRIMARY KEY, customer_name VARCHAR(20),city varchar(20),state varchar(20), signup_date DATE);
ALTER TABLE Customers MODIFY signup_date DATE;
INSERT INTO Customers
(customer_id, customer_name, city, state, signup_date)
VALUES
(1, 'bhanu', 'Hyderabad', 'Telangana', '2025-01-10'),
(2, 'Priya', 'Chennai', 'Tamil Nadu', '2025-01-15'),
(3, 'niha', 'Bangalore', 'Karnataka', '2025-02-05'),
(4, 'mahi', 'Hyderabad', 'Telangana', '2025-02-20'),
(5, 'ramya', 'Mumbai', 'Maharashtra', '2025-03-01'),
(6, 'Rahul', 'Vijayawada', 'Andhra Pradesh', '2025-03-15'),
(7, 'manya', 'Chennai', 'Tamil Nadu', '2025-04-10'),
(8, 'Arjun', 'Pune', 'Maharashtra', '2025-04-25');

SELECT*FROM Customers;
CREATE TABLE Orders( order_id INT PRIMARY KEY,  customer_id int, order_date DATE, order_status VARCHAR(10), payment_method VARCHAR(13),FOREIGN KEY (customer_id) REFERENCES Customer(customer_id));
INSERT INTO Orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1001, 1, '2025-05-01', 'Delivered', 'UPI'),
(1002, 2, '2025-05-03', 'Delivered', 'Card'),
(1003, 1, '2025-05-05', 'Delivered', 'UPI'),
(1004, 3, '2025-05-08', 'Cancelled', 'Card'),
(1005, 4, '2025-05-10', 'Delivered', 'Cash'),
(1006, 5, '2025-05-12', 'Shipped', 'UPI'),
(1007, 6, '2025-05-15', 'Delivered', 'Card'),
(1008, 7, '2025-05-18', 'Delivered', 'UPI'),
(1009, 8, '2025-05-20', 'Delivered', 'Card'),
(1010, 2, '2025-05-22', 'Delivered', 'UPI');
 
 CREATE TABLE Order_Details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),

    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
        REFERENCES Products(product_id)
);

INSERT INTO Order_Details
(order_detail_id, order_id, product_id, quantity, price)
VALUES
(1, 1001, 101, 1, 55000),
(2, 1001, 102, 2, 800),
(3, 1002, 104, 2, 700),
(4, 1003, 103, 1, 1500),
(5, 1003, 105, 1, 1400),
(6, 1004, 106, 1, 3500),
(7, 1005, 106, 1, 3500),
(8, 1006, 108, 2, 350),
(9, 1007, 107, 3, 500),
(10, 1008, 104, 1, 700),
(11, 1009, 102, 1, 800),
(12, 1010, 105, 2, 1400);

SELECT*FROM Categories;
SELECT*FROM Products;
SELECT*FROM Customers;
SELECT*FROM Orders;
SELECT*FROM Order_Details;

USE EcommerceDB; 
SELECT*FROM Order_Details;

USE EcommerceDB; 
SHOW TABLES;

-- TOTAL CUSTOMERS --
SELECT COUNT(*) AS total_customers
FROM Customers;

-- TOTAL PRODUCTS--
SELECT COUNT(*) AS total_products
FROM Products;
-- TOTAL ORDERS --
SELECT COUNT(*) AS total_orders
FROM Orders;
-- Total revenue--
SELECT SUM(quantity*price) AS total_revenue
FROM Order_Details;
-- Product wise revenue--
SELECT Products.product_name,SUM(Order_Details.quantity*Order_Details.price) as total_revenue FROM Products INNER JOIN Order_Details ON Products.product_id = Order_Details.product_id GROUP BY Products.product_id,Products.product_name ORDER BY total_revenue DESC;
-- categories wise  revenue--
SELECT Categories.category_name, SUM(Order_Details.quantity*Order_Details.price) as total_revenue FROM Categories
INNER JOIN Products 
  ON Categories.category_id = Products.category_id
INNER JOIN Order_Details
	ON Products.product_id = Order_Details.product_id
group by Categories.category_name, Categories.category_id order by total_revenue DESC;
-- top customer by purchase value --
SELECT Customers.customer_name, SUM(Order_Details.quantity*Order_Details.price) as purchase_value FROM Customers
INNER JOIN Orders 
  ON Customers.customer_id = Orders.customer_id
INNER JOIN Order_Details
	ON Orders.order_id = Order_Details.order_id
group by Customers.customer_name, Customers.customer_id order by purchase_value DESC;
--
SELECT order_status ,COUNT(*) as total_orders FROM Orders group by order_status;
--
SELECT payment_method ,COUNT(*) as total_orders FROM Orders group by payment_method order by total_orders DESC;
--
SELECT
    DATE_FORMAT(Orders.order_date, '%Y-%m') AS sales_month,
    SUM(Order_Details.quantity * Order_Details.price) AS total_sales
FROM Orders
INNER JOIN Order_Details
    ON Orders.order_id = Order_Details.order_id
WHERE Orders.order_status = 'Delivered'
GROUP BY DATE_FORMAT(Orders.order_date, '%Y-%m')
ORDER BY sales_month;

SELECT
    SUM(od.quantity * od.price) AS delivered_revenue
FROM Orders o
INNER JOIN Order_Details od
    ON o.order_id = od.order_id
WHERE o.order_status = 'Delivered';

SELECT
    p.product_name,
    SUM(od.quantity) AS total_quantity_sold
FROM Products p
INNER JOIN Order_Details od
    ON p.product_id = od.product_id
INNER JOIN Orders o
    ON od.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC;

SELECT
    city,
    COUNT(*) AS total_customers
FROM Customers
GROUP BY city
ORDER BY total_customers DESC;

SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.order_status,
    o.payment_method
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
ORDER BY o.order_date;

SELECT
    AVG(order_total) AS average_order_value
FROM (
    SELECT
        o.order_id,
        SUM(od.quantity * od.price) AS order_total
    FROM Orders o
    INNER JOIN Order_Details od
        ON o.order_id = od.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.order_id
) AS order_summary;

SELECT
    COUNT(*) AS total_orders,
    SUM(CASE
        WHEN order_status = 'Cancelled' THEN 1
        ELSE 0
    END) AS cancelled_orders,
    ROUND(
        SUM(CASE
            WHEN order_status = 'Cancelled' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS cancellation_percentage
FROM Orders;
