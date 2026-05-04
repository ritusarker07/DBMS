CREATE DATABASE StoreDB;
USE StoreDB;
CREATE DATABASE IF NOT EXISTS StoreDB;
CREATE TABLE CustomerAndSuppliers (
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100),
type VARCHAR(20)
);
CREATE TABLE Items (
item_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100),
category VARCHAR(50),
price DECIMAL(10,2)
);
CREATE TABLE Transactions (
trans_id INT PRIMARY KEY AUTO_INCREMENT,
item_id INT,
quantity INT,
trans_date DATE,
FOREIGN KEY (item_id) REFERENCES Items(item_id)
);
INSERT INTO Items (name, category, price) VALUES
('Laptop', 'Electronics', 800),
('Mouse', 'Electronics', 20),
('Keyboard', 'Electronics', 45),
('Math Book', 'Books', 15),
('Novel', 'Books', 12),
('Pen', 'Stationery', 2),
('Notebook', 'Stationery', 5);
DELIMITER //
CREATE PROCEDURE sp_category_summary()
BEGIN
SELECT
category AS "Category",
COUNT(item_id) AS "Total number of items",
AVG(price) AS "Average Price"
FROM Items
GROUP BY category
ORDER BY category;
END //
DELIMITER ;
DELIMITER //
CREATE PROCEDURE sp_items_cheaper_than(
IN p_cat_name VARCHAR(50),
IN p_price_value DECIMAL(10,2)
)
BEGIN
SELECT *
FROM Items
WHERE category = p_cat_name
AND price < p_price_value
ORDER BY price;
END //
DELIMITER ;
DROP PROCEDURE IF EXISTS sp_increase_until_avg;
DELIMITER //
CREATE PROCEDURE sp_increase_until_avg(
IN p_cat_name VARCHAR(50),
IN p_desired_avg DECIMAL(10,2)
)
BEGIN
DECLARE current_avg DECIMAL(10,2);
DECLARE counter INT DEFAULT 0;
REPEAT
-- Current average price
SELECT AVG(price)
INTO current_avg
FROM Items
WHERE category = p_cat_name;
-- Increase price by 10%
IF current_avg < p_desired_avg THEN
UPDATE Items
SET price = price * 1.10
WHERE category = p_cat_name;
END IF;
SET counter = counter + 1;
UNTIL current_avg >= p_desired_avg
OR counter >= 100
END REPEAT;
-- Final result
SELECT
p_cat_name AS "Category",
AVG(price) AS "New Average Price",
COUNT(item_id) AS "Total Items"
FROM Items
WHERE category = p_cat_name;
END //
DELIMITER ;
CALL sp_category_summary();
CALL sp_items_cheaper_than('Electronics', 100);
SET SQL_SAFE_UPDATES = 0;
CALL sp_increase_until_avg('Books', 20);