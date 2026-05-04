-- TASK 1
-- Trigger on Transactions table to update sold_amnt or proc_amnt
-- in CustomersAndSuppliers table automatically

-- Create CustomersAndSuppliers Table
create database company;
use company;
CREATE TABLE CustomersAndSuppliers (
    cust_supp_id VARCHAR(6) PRIMARY KEY,
    name VARCHAR(50),
    sold_amnt DECIMAL(10,2) DEFAULT 0,
    proc_amnt DECIMAL(10,2) DEFAULT 0
);

-- Create Transactions Table
CREATE TABLE Transactions (
    tran_id INT AUTO_INCREMENT PRIMARY KEY,
    cust_supp_id VARCHAR(6),
    tran_amount DECIMAL(10,2),
    tran_type CHAR(1),
    FOREIGN KEY (cust_supp_id)
    REFERENCES CustomersAndSuppliers(cust_supp_id)
);

-- Create Trigger
DELIMITER //

CREATE TRIGGER trg_update_customer_supplier
AFTER INSERT ON Transactions
FOR EACH ROW
BEGIN
    IF NEW.tran_type = 'S' THEN
        UPDATE CustomersAndSuppliers
        SET sold_amnt = sold_amnt + NEW.tran_amount
        WHERE cust_supp_id = NEW.cust_supp_id;

    ELSEIF NEW.tran_type = 'P' THEN
        UPDATE CustomersAndSuppliers
        SET proc_amnt = proc_amnt + NEW.tran_amount
        WHERE cust_supp_id = NEW.cust_supp_id;
    END IF;
END //

DELIMITER ;
INSERT INTO CustomersAndSuppliers 
VALUES 
('C001', 'ABC Traders', 30000, 10000),
('C002', 'XYZ Suppliers', 250000, 20000);

INSERT INTO Transactions (cust_supp_id, tran_amount, tran_type)
VALUES
 ('C001', 5000, 'S'),
 ('C002', 10000, 'P');



SELECT * 
FROM CustomersAndSuppliers;
SELECT * 
FROM Transactions ;
drop database company;


