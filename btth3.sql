CREATE DATABASE Nha_sach_Book_Worm;
USE Nha_sach_Book_Worm;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0,
    publish_year INT,

    FOREIGN KEY (author_id) REFERENCES authors(id),
    CHECK (price >= 0)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone CHAR(10) NOT NULL UNIQUE,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyen Nhat Anh', 1955, 'Vietnam'),
('Agatha Christie', 1890, 'UK'),
('Dale Carnegie', 1888, 'USA');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mat biec', 'Van hoc', 1, 80000, 1990),
('Toi thay hoa vang tren co xanh', 'Van hoc', 1, 90000, 2010),
('And Then There Were None', 'Trinh tham', 2, 120000, 1939),
('Murder on the Orient Express', 'Trinh tham', 2, 150000, 1934),
('The ABC Murders', 'Trinh tham', 2, 110000, 1936),
('Dac nhan tam', 'Ky nang', 3, 100000, 1936),
('How to Win Friends', 'Ky nang', 3, 130000, 1936),
('Public Speaking', 'Ky nang', 3, 95000, 1915);


INSERT INTO customers (full_name, email, phone) VALUES
('Tran Van A', 'a@gmail.com', '0123456789'),
('Le Thi B', 'b@gmail.com', '0987654321'),
('Pham Van C', 'c@gmail.com', '0111111111'),
('Nguyen Van D', 'd@gmail.com', '0222222222'),
('Hoang Thi E', 'e@gmail.com', '0333333333');
-- cố tình nhập trùng thông tin 
INSERT INTO customers (full_name, email, phone)
VALUES ('Nguoi Loi', 'a@gmail.com', '0444444444');

SELECT *
FROM books
WHERE category = 'Trinh tham'
  AND price < 100000;
  
  SELECT *
FROM customers
WHERE email LIKE '%@gmail.com';

SELECT *
FROM books
ORDER BY price DESC
LIMIT 3;
SET SQL_SAFE_UPDATES = 0;

UPDATE books
SET price = price * 0.9
WHERE publish_year < 2020;

SET SQL_SAFE_UPDATES = 1;

