-- Tạo CSDL và các bảng
CREATE DATABASE kt_hackathon;
USE kt_hackathon;

-- bảng Customer
CREATE TABLE Customer(
customer_id VARCHAR(5) PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
phone VARCHAR(15) NOT NULL UNIQUE
);

-- Bảng Brands
CREATE TABLE Brands(
brand_id VARCHAR(5) PRIMARY KEY,
brand_name VARCHAR(100) NOT NULL UNIQUE
);

-- Bảng Products
CREATE TABLE Products(
product_id VARCHAR(5) NOT NULL PRIMARY KEY,
product_name VARCHAR(100) NOT NULL UNIQUE,
brand_id VARCHAR(5) NOT NULL,
FOREIGN KEY (brand_id) REFERENCES Brands(brand_id),
price DECIMAL(10,2) NOT NULL,
stock INT NOT NULL
);

CREATE TABLE Orders(
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id VARCHAR(5),
FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
product_id VARCHAR(50),
FOREIGN KEY (product_id) REFERENCES Products(product_id),
status VARCHAR(20) NOT NULL,
order_date DATE
);

-- Thêm dữ liệu cho các bảng
INSERT INTO Customer VALUES
('C01','Nguyễn Văn An','an.nv@gmail.com',0911111111),
('C02','Nguyễn Thị Mai','mai.nv@gmail.com',0922222222),
('C03','Trần Quang Hải','hai.tq@gmail.com',0933333333),
('C04','Phạm Bảo Ngọc','ngoc.pb@gmail.com',0944444444),
('C05','Vũ Đức Đam','dam.vd@gmail.com',0955555555);

INSERT INTO Brands VALUES 
('B01','Apple'),
('B02','Samsung'),
('B03','Sony'),
('B04','Dell');

INSERT INTO Products VALUES
('P01','iPhone 15 Pro Max','B01',30000000,10),
('P02','MacBook Pro M3','B01',45000000,5),
('P03','Galaxy S24 Ultra','B02',25000000,5),
('P04','PlayStation 5','B03',15000000,8),
('P05','Dell XPS 15','B04',35000000,15);

INSERT INTO Orders(customer_id,product_id,status,order_date) VALUES 
('C01','P01','Pending','2025-10-01'),
('C02','P03','Completed','2025-10-02'),
('C01','P02','Completed','2025-10-03'),
('C04','P05','Cancelled','2025-10-04'),
('C05','P01','Pending','2025-10-05');

-- Truy vấn dữ liệu cơ bản
-- 4.Cập nhật số điện thoại
UPDATE Customer
SET phone=0999999999
WHERE customer_id='C03';

-- Xóa tất cả các bản ghi đơn hàng trong bảng Orders có trạng thái 'Completed' và đặt trước ngày '2025-10-03'
DELETE FROM Orders 
WHERE status='Completed' AND order_date<'2025-10-03';
-- Liệt kê các sản phẩm gồm product_id,product_name,price
SELECT product_id,product_name,price
FROM Products
WHERE price BETWEEN 15000000 AND 30000000 AND stock>0;

-- Lấy thông tin full_name,email của những khách hàng họ 'Nguyễn'
SELECT full_name,email
FROM Customer
WHERE full_name LIKE 'Nguyễn%';


SELECT order_id,customer_id,order_date
FROM Orders
INNER JOIN Customers.customer_id=Orders.customer_id
ORDER BY order_date DESC;

SELECT price
FROM Products
WHERE price IN (SELECT price=MAX(price));


-- Truy vấn dữ liệu nâng cao
SELECT order_id,full_name,product_name,order_date
FROM Orders,Customer,Products
WHERE status='Pening';


SELECT status, SUM(total_order)
FROM Orders;

SELECT full_name,phone
FROM Customer
INNER JOIN Products ON Products.product_id=Orders.product_id
WHERE product_name='iPhone 15 Pro Max';