use orders;
CREATE TABLE MenuItems (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(8,2)
);

-- Create Tables table
CREATE TABLE Tables (
    table_id INT PRIMARY KEY AUTO_INCREMENT,
    table_number INT NOT NULL,
    capacity INT
);

-- Create Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    table_id INT,
    order_time DATETIME,
    FOREIGN KEY (table_id) REFERENCES Tables(table_id)
);

-- Create OrderItems table
CREATE TABLE OrderItems (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    item_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
);
select *from MenuItems;
-- Insert data into MenuItems
INSERT INTO MenuItems (name, category, price) VALUES
('Margherita Pizza', 'Main Course', 299.00),
('Veg Burger', 'Main Course', 149.00),
('French Fries', 'Snack', 99.00),
('Coke', 'Beverage', 49.00),
('Brownie', 'Dessert', 89.00);

-- Insert data into Tables
INSERT INTO Tables (table_number, capacity) VALUES
(1, 4), (2, 2), (3, 6);

-- Insert data into Orders
INSERT INTO Orders (table_id, order_time) VALUES
(1, '2025-08-01 12:00:00'),
(2, '2025-08-01 12:30:00'),
(3, '2025-08-01 13:00:00'),
(1, '2025-08-01 13:15:00'),
(2, '2025-08-01 13:45:00'),
(3, '2025-08-01 14:00:00'),
(1, '2025-08-01 14:30:00'),
(2, '2025-08-01 15:00:00'),
(3, '2025-08-01 15:30:00'),
(1, '2025-08-01 16:00:00');

-- Insert data into OrderItems
INSERT INTO OrderItems (order_id, item_id, quantity) VALUES
(1, 1, 2), (1, 4, 2),
(2, 2, 1), (2, 5, 1),
(3, 3, 2), (3, 4, 2),
(4, 1, 1), (4, 5, 2),
(5, 2, 2), (5, 3, 1),
(6, 1, 1), (6, 4, 1),
(7, 5, 3),
(8, 2, 1), (8, 4, 1),
(9, 3, 1), (9, 5, 1),
(10, 1, 1), (10, 2, 1), (10, 4, 1);

select * from menuitems;

SELECT * FROM MenuItems WHERE price > 200;
SELECT * FROM MenuItems ORDER BY price ASC LIMIT 1;
SELECT COUNT(*) AS total_orders FROM Orders;
SELECT o.order_id, t.table_number, o.order_time
FROM Orders o
JOIN Tables t ON o.table_id = t.table_id;
SELECT m.name, SUM(oi.quantity) AS total_ordered
FROM OrderItems oi
JOIN MenuItems m ON oi.item_id = m.item_id
GROUP BY m.name
ORDER BY total_ordered DESC
LIMIT 1;
SELECT m.name, SUM(oi.quantity) AS total_quantity
FROM OrderItems oi
JOIN MenuItems m ON oi.item_id = m.item_id
GROUP BY m.name
ORDER BY total_quantity DESC
LIMIT 3;

SELECT order_id, SUM(quantity) AS total_items
FROM OrderItems
GROUP BY order_id;

SELECT DATE(order_time) AS order_date,
       SUM(oi.quantity * m.price) AS total_revenue
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN MenuItems m ON oi.item_id = m.item_id
GROUP BY DATE(order_time)
ORDER BY order_date;

SELECT table_id, MIN(order_time) AS first_order_time
FROM Orders
GROUP BY table_id;

SELECT order_id
FROM OrderItems oi
JOIN MenuItems m ON oi.item_id = m.item_id
GROUP BY order_id
HAVING SUM(m.category = 'Main Course') > 0
   AND SUM(m.category = 'Beverage') > 0;

SELECT 
  HOUR(order_time) AS order_hour,
  COUNT(*) AS orders_count
FROM Orders
GROUP BY HOUR(order_time)
ORDER BY order_hour;

SELECT 
  oi.order_id,
  SUM(oi.quantity * m.price) AS total_bill
FROM OrderItems oi
JOIN MenuItems m ON oi.item_id = m.item_id
GROUP BY oi.order_id;


SELECT 
  AVG(TIMESTAMPDIFF(MINUTE, prev_order, next_order)) AS avg_minutes_between_orders
FROM (
  SELECT 
    order_time AS next_order,
    LAG(order_time) OVER (ORDER BY order_time) AS prev_order
  FROM Orders
) AS time_diff
WHERE prev_order IS NOT NULL;

SELECT m.category, SUM(oi.quantity * m.price) AS total_sales
FROM OrderItems oi
JOIN MenuItems m ON oi.item_id = m.item_id
GROUP BY m.category;


SELECT 
  o.order_id,
  m.category,
  SUM(oi.quantity * m.price) AS category_revenue
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN MenuItems m ON oi.item_id = m.item_id
GROUP BY o.order_id, m.category
ORDER BY o.order_id, m.category;


SELECT t.table_number, SUM(oi.quantity * m.price) AS total_revenue
FROM Orders o
JOIN Tables t ON o.table_id = t.table_id
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN MenuItems m ON oi.item_id = m.item_id
GROUP BY t.table_number
ORDER BY total_revenue DESC
LIMIT 1;


SELECT DATE(order_time) AS order_date,
       SUM(oi.quantity * m.price) AS total_revenue
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN MenuItems m ON oi.item_id = m.item_id
GROUP BY DATE(order_time)
ORDER BY order_date;

