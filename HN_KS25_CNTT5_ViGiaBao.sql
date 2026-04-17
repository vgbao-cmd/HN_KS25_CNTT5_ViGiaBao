-- Tạo DATABASE
CREATE DATABASE ShopManager;
USE ShopManager;
-- Tạo bảng
CREATE TABLE Categories(
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);
CREATE TABLE Products(
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price>0),
    stock INT CHECK(stock>0),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

INSERT INTO Categories (category_name)
VALUES ('Điện tử'),
	('Thời trang');

INSERT INTO Products (product_name, price, stock, category_id)
VALUES('iPhone 15', 25000000, 10, 1),
	('Samsung S23', 20000000, 5, 1),
	('Áo sơ mi nam', 500000, 50, 2),
	('Giày thể thao', 1200000, 20, 2);
-- Cập nhật
UPDATE Products SET price = 26000000 WHERE product_name = 'iPhone 15';
UPDATE Products SET stock = stock + 10;
-- Xóa
DELETE FROM Products WHERE product_id = 4;
DELETE FROM Products WHERE price < 1000000;

