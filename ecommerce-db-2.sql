create table users (
user_id int auto_increment primary key,
name varchar(100) not null,
email varchar(100) not null,
created_at datetime default current_timestamp, 
status enum('active','inactive') default 'active'
);

create table categories(
category_id int auto_increment primary key,
name varchar(100) not null,
parent_id int,
foreign key (parent_id) references categories(category_id) on delete set null
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT,
    name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    cost DECIMAL(10,2),
    status ENUM('active','inactive') DEFAULT 'active',
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE inventory (
    product_id INT PRIMARY KEY,
    on_hand_qty INT DEFAULT 0,
    reorder_level INT DEFAULT 5,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Orders
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('pending','paid','shipped','delivered','cancelled') DEFAULT 'pending',
    payment_method ENUM('card','upi','cod','netbanking'),
    total_amount DECIMAL(12,2),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Order Items
CREATE TABLE order_items (
    order_id INT,
    line_no INT,
    product_id INT,
    qty INT NOT NULL,
    unit_price DECIMAL(10,2),
    discount_pct DECIMAL(5,2) DEFAULT 0,
    PRIMARY KEY (order_id, line_no),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Shipments
CREATE TABLE shipments (
    shipment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    shipped_at DATETIME,
    delivered_at DATETIME,
    carrier VARCHAR(50),
    status ENUM('shipped','delivered','delayed') DEFAULT 'shipped',
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- Returns
CREATE TABLE returns (
    return_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    qty INT,
    reason VARCHAR(255),
    refunded_amount DECIMAL(10,2),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Payments
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    paid_at DATETIME,
    amount DECIMAL(12,2),
    status ENUM('success','failed','pending') DEFAULT 'success',
    method ENUM('card','upi','cod','netbanking'),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
INSERT INTO users (name,email) VALUES
('Alice','alice@example.com'),
('Bob','bob@example.com'),
('Charlie','charlie@example.com'),
('David','david@example.com'),
('Eva','eva@example.com');

INSERT INTO categories (name) VALUES
('Electronics'),('Clothing'),('Books');

INSERT INTO products (category_id,name,sku,price,cost) VALUES
(1,'Smartphone','SKU001',500.00,300.00),
(1,'Laptop','SKU002',1000.00,700.00),
(2,'T-shirt','SKU003',20.00,10.00),
(2,'Jeans','SKU004',40.00,20.00),
(3,'Novel','SKU005',15.00,7.00);

INSERT INTO inventory VALUES
(1,100,5),(2,50,5),(3,200,10),(4,150,10),(5,300,20);

-- Orders
INSERT INTO orders (user_id,status,payment_method,total_amount) VALUES
(1,'paid','card',520.00),
(2,'delivered','upi',1040.00),
(3,'shipped','cod',35.00),
(1,'delivered','card',1015.00),
(4,'paid','netbanking',40.00);

-- Order Items
INSERT INTO order_items VALUES
(1,1,1,1,500.00,0),
(1,2,3,1,20.00,0),
(2,1,2,1,1000.00,0),
(2,2,4,1,40.00,0),
(3,1,5,2,15.00,0),
(4,1,2,1,1000.00,0),
(4,2,5,1,15.00,0),
(5,1,4,1,40.00,0);

-- Payments
INSERT INTO payments (order_id,paid_at,amount,status,method) VALUES
(1,NOW(),520.00,'success','card'),
(2,NOW(),1040.00,'success','upi'),
(3,NOW(),35.00,'success','cod'),
(4,NOW(),1015.00,'success','card'),
(5,NOW(),40.00,'success','netbanking');

-- Shipments
INSERT INTO shipments (order_id,shipped_at,delivered_at,carrier,status) VALUES
(2,NOW()-INTERVAL 5 DAY,NOW()-INTERVAL 2 DAY,'DHL','delivered'),
(4,NOW()-INTERVAL 7 DAY,NOW()-INTERVAL 3 DAY,'FedEx','delivered');



