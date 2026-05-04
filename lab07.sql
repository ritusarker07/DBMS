CREATE DATABASE trigger_demo;
USE trigger_demo;
drop database trigger_demo;
CREATE TABLE Accounts (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    balance INT
);

CREATE TABLE Transactions (
    t_id INT AUTO_INCREMENT PRIMARY KEY,
    acc_id INT,
    amount INT,
    type VARCHAR(10)
);
INSERT INTO Accounts VALUES
(1, 'Ritu', 1000),
(2, 'Amit', 2000);

select * from accounts;
DELIMITER //
CREATE TRIGGER deposit_trigger
AFTER INSERT ON Transactions
FOR EACH ROW
BEGIN
    IF NEW.type = 'deposit' THEN
        UPDATE Accounts
        SET balance = balance + NEW.amount
        WHERE id = NEW.acc_id;
    END IF;
END //

DELIMITER ;
INSERT INTO Transactions (acc_id, amount, type)
VALUES (1, 500, 'deposit');
select * from transactions;