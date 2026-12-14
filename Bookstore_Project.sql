CREATE DATABASE Bookstore;
USE Bookstore;

CREATE TABLE IF NOT EXISTS Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(256),
    author VARCHAR(256),
    genre VARCHAR(25),
    published_year INT,
    price DECIMAL(10 , 2 ),
    stock INT
);

LOAD DATA LOCAL INFILE 'F:/BIT TRAINING/MySQL/SQL_Resume_Project-main/SQL_Resume_Project-main/Books.csv'
INTO TABLE Books
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(256),
    email VARCHAR(256),
    phone INT,
    city VARCHAR(256),
    country VARCHAR(256)
);
    
LOAD DATA LOCAL INFILE 'F:/BIT TRAINING/MySQL/SQL_Resume_Project-main/SQL_Resume_Project-main/Customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

CREATE TABLE IF NOT EXISTS orders (
    order_id INT,
    customer_id INT,
    book_id INT,
    order_date DATE,
    quantity INT,
    total_amount DECIMAL(10 , 2 )
);
    
LOAD DATA LOCAL INFILE 'F:/BIT TRAINING/MySQL/SQL_Resume_Project-main/SQL_Resume_Project-main/Orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


SELECT * FROM books;
SELECT * FROM customers;
SELECT * FROM orders;

