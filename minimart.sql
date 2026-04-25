CREATE DATABASE minimart;
USE minimart;
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(255),
    customer_type ENUM('Normal','VIP')
);
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(100),
    price DECIMAL(10,2),
    stock INT
);
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status ENUM('completed','cancelled'),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('loc shadow','0901111111','HCM','VIP'),
('prime kofe','0902222222','HN','Normal'),
('tin fukuda','0903333333','DN','Normal'),
('kinl chill','0904444444','HCM','VIP'),
('hong quan','0905555555','HN','Normal'),
('vinh ubt','0906666666','DN','Normal'),
('popby','0907777777','HCM','Normal');
INSERT INTO products (product_name, category, price, stock) VALUES
('milo','Drink',20000,50),
('pesi','Drink',15000,40),
('bread','Food',10000,30),
('cake','Food',25000,20),
('apple','Fruit',5000,100),
('chuoi','Fruit',4000,80),
('oreo','Fruit',6000,60),
('nuoc loc','Drink',10000,0),
('mi tom','Food',7000,70),
('trung','Food',3000,200);
INSERT INTO orders (customer_id, order_date, status) VALUES
(1,'2024-04-01','completed'),
(2,'2024-04-02','completed'),
(3,'2024-04-03','cancelled'),
(4,'2024-04-04','completed'),
(5,'2024-04-05','completed');
INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1,1,2,40000),
(1,3,1,10000),
(1,5,5,25000),
(2,2,3,45000),
(2,4,2,50000),
(3,6,4,16000),
(3,7,2,12000),
(4,1,1,20000),
(4,9,3,21000),
(4,10,10,30000),
(5,3,2,20000),
(5,5,3,15000);
UPDATE products
SET stock = stock - 5
WHERE id = 1;