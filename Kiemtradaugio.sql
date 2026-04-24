use shopmanager;

create table categories (
	category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
    
); 

create table products (
	product_id INT AUTO_INCREMENT PRIMARY KEY ,
	product_name VARCHAR(50) NOT NULL,
	price DECIMAL(15,2),
	stock INT,
	category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)

);

INSERT INTO categories (category_name) VALUES ('Điện tử'), ('Thời trang');

INSERT INTO products ( product_name, price, stock, category_id) VALUE
('IPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Áo sơ mi nam', 500000, 50, 2),
('Giày thể thao', 25000000, 20, 2);

SET SQL_SAFE_UPDATES = 0;

UPDATE products 
SET price = 26000000
WHERE product_name = 'IPhone 15';	

UPDATE products 
SET stock = stock + 10 
WHERE category_id = (SELECT category_id FROM Categories WHERE category_name = 'Điện tử');

DELETE FROM products 
WHERE product_id = 4;

DELETE FROM products 
WHERE price < 1000000;

SELECT * FROM products; -- lấy ra tất cả sản phẩm có trong bảng 

SELECT * FROM products 
WHERE stock > 15;

SELECT * FROM products 
WHERE price BETWEEN 1000000 AND 25000000;

SELECT * FROM products 
WHERE product_name <> 'iPhone 15' AND stock > 0;

--  lấy sản phẩm không thuộc danh mục 1 và có giá lớn hơn 500,000
SELECT * FROM products 
WHERE category_id != 1 AND price > 500000;
