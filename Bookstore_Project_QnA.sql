USE Bookstore;

# 1) Retrieve all books in the "Fiction" genre
SELECT * FROM books 
WHERE genre = 'Fiction';

# 2) Find books published after the year 1950
SELECT * FROM books 
WHERE published_year >= 1950;

# 3) List all customers from the Canada
SELECT * FROM customers 
WHERE country = "Canada";

# 4) Show orders placed in November 2023
SELECT * FROM orders 
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

# 5) Retrieve the total stock of books available
SELECT sum(stock) AS Total_Stock FROM books;
SELECT COALESCE(SUM(stock), 0) AS Total_Stock FROM books;  

# 6) Find the details of the most expensive book
SELECT * FROM books 
WHERE price = (SELECT max(price) FROM books);

# 7) Show all customers who ordered more than 1 quantity of a book
SELECT * FROM orders 
WHERE quantity>1;

# 8) Retrieve all orders where the total amount exceeds $20
SELECT * FROM orders 
WHERE total_amount>20
ORDER BY total_amount;

# 9) List all Genres Available in the Books Table
SELECT DISTINCT(genre) AS Genres FROM books;

# 10) Find the book with the Lowest Stock
SELECT * FROM books 
WHERE stock = (SELECT min(Stock) FROM Books);

# 11) Calculate the total revenue generated from all orders
SELECT sum(total_amount) AS Total_Revenue 
FROM orders;

# 12) Retrieve the total number of books sold for each genre
SELECT B.genre,sum(O.quantity) AS "Books Sold" FROM books B
JOIN orders O ON B.book_id = O.book_id
GROUP BY B.genre
ORDER BY sum(O.quantity) DESC;

# 13) Find the average price of books in the "Fantasy" Genre
SELECT genre,ROUND(AVG(price),2) AS Average_Price 
FROM BOOKS 
WHERE genre = "fantasy";

# 14) List customers who have placed atleast 2 orders
SELECT O.customer_id,C.name,COUNT(O.order_id) AS Number_of_Orders FROM orders O
JOIN customers C ON O.customer_id = C.customer_id
GROUP BY O.customer_id
HAVING COUNT(O.order_id)>=2;

# 15) Find the most frequently ordered book
SELECT O.book_id,B.title,count(O.order_id) AS ORDER_COUNT 
FROM orders O
JOIN books B  ON B.book_id = O.book_id
GROUP BY book_id
HAVING count(order_id) = (
	SELECT MAX(order_count) FROM (
		SELECT COUNT(order_id) AS order_count
		FROM orders
		GROUP BY book_id
    ) AS NEW_TABLE
);

# 16) Show the Top 3 most expensive books of 'Fantasy' Genre
SELECT * FROM books 
WHERE Genre = 'fantasy'
ORDER BY price DESC
LIMIT 3;

# 17) Retrieve the total quantity of books sold by each author
SELECT B.author, SUM(O.quantity) AS Total_Units_Sold
FROM orders O
JOIN books B ON B.book_id = O.book_id
GROUP BY B.author
ORDER BY Total_Units_Sold DESC;

# 18) List the cities where customers who spent over $30 are located
SELECT C.city,sum(O.total_amount) AS Amount_Spent 
FROM orders O
JOIN customers C ON O.customer_id = C.customer_id
GROUP BY C.customer_id, C.city
HAVING Amount_Spent>=30
ORDER BY Amount_Spent DESC;

# 19) Find the customer who spent the most on orders
SELECT O.customer_id,C.name,sum(O.total_amount) AS Amount_Spent FROM orders O 
JOIN customers C ON C.customer_id = O.customer_id
GROUP BY customer_id 
ORDER BY Amount_Spent DESC 
LIMIT 1;

# 20) Calculate the stock remaining after fulfilling all orders
SELECT B.Book_id,B.Title,B.Stock,
COALESCE(SUM(O.quantity),0) AS Order_Quantity,
B.stock-COALESCE(SUM(O.quantity),0) AS Remaining_Stock
FROM books B
LEFT JOIN orders O ON B.book_id = O.book_id
GROUP BY book_id
ORDER BY book_id;