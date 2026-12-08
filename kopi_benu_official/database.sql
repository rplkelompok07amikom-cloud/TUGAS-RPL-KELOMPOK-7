CREATE DATABASE IF NOT EXISTS kopi_benu CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE kopi_benu;

CREATE TABLE users (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(120) NOT NULL UNIQUE,
 phone VARCHAR(25),
 address TEXT,
 password VARCHAR(255) NOT NULL,
 role ENUM('customer','admin','kasir','helper') NOT NULL DEFAULT 'customer',
 is_member TINYINT(1) NOT NULL DEFAULT 0,
 member_code VARCHAR(30) UNIQUE,
 points INT NOT NULL DEFAULT 0,
 member_level ENUM('Basic','Silver','Gold') NOT NULL DEFAULT 'Basic',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(80) NOT NULL
);

CREATE TABLE products (
 id INT AUTO_INCREMENT PRIMARY KEY,
 category_id INT,
 name VARCHAR(120) NOT NULL,
 description TEXT,
 price DECIMAL(12,2) NOT NULL,
 stock INT NOT NULL DEFAULT 0,
 image VARCHAR(255),
 active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(category_id) REFERENCES categories(id) ON DELETE SET NULL
);

CREATE TABLE orders (
 id INT AUTO_INCREMENT PRIMARY KEY,
 order_code VARCHAR(30) NOT NULL UNIQUE,
 user_id INT NULL,
 customer_name VARCHAR(100) NOT NULL,
 customer_phone VARCHAR(25),
 order_type ENUM('takeaway','delivery') NOT NULL,
 delivery_address TEXT,
 pickup_time DATETIME NULL,
 subtotal DECIMAL(12,2) NOT NULL,
 discount DECIMAL(12,2) NOT NULL DEFAULT 0,
 delivery_fee DECIMAL(12,2) NOT NULL DEFAULT 0,
 total DECIMAL(12,2) NOT NULL,
 payment_method VARCHAR(40) NOT NULL,
 payment_status ENUM('pending','paid','failed') DEFAULT 'pending',
 order_status ENUM('baru','diproses','siap','diantar','selesai','dibatalkan') DEFAULT 'baru',
 notes TEXT,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE order_items (
 id INT AUTO_INCREMENT PRIMARY KEY,
 order_id INT NOT NULL,
 product_id INT NULL,
 product_name VARCHAR(120) NOT NULL,
 price DECIMAL(12,2) NOT NULL,
 quantity INT NOT NULL,
 subtotal DECIMAL(12,2) NOT NULL,
 FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE,
 FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE SET NULL
);

CREATE TABLE stock_logs (
 id INT AUTO_INCREMENT PRIMARY KEY,
 product_id INT NOT NULL,
 change_qty INT NOT NULL,
 note VARCHAR(255),
 user_id INT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE CASCADE,
 FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE member_points (
 id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT NOT NULL,
 order_id INT NULL,
 points_change INT NOT NULL,
 note VARCHAR(255),
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,
 FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE SET NULL
);

INSERT INTO categories(name) VALUES ('Coffee'),('Non Coffee'),('Snack');
INSERT INTO products(category_id,name,description,price,stock,image) VALUES
(1,'Es Kopi Susu Benu','Espresso, susu segar, dan gula aren khas Benu.',18000,40,''),
(1,'Americano','Espresso dengan air, tersedia panas atau dingin.',15000,35,''),
(1,'Cafe Latte','Espresso dan susu dengan rasa lembut.',22000,25,''),
(1,'Caramel Macchiato','Kopi susu dengan sentuhan karamel.',25000,20,''),
(2,'Matcha Latte','Matcha pilihan dengan susu segar.',23000,20,''),
(2,'Chocolate','Minuman cokelat creamy.',20000,25,''),
(3,'Croissant','Pastry renyah untuk teman minum kopi.',17000,15,''),
(3,'Pisang Cokelat','Camilan pisang dengan cokelat.',14000,20,'');

-- Akun demo: password seluruh akun adalah password
-- Silakan ubah password setelah login. Hash dibuat oleh PHP saat setup pertama.
