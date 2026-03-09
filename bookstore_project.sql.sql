DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
	Book_Id SERIAL PRIMARY KEY,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(50),
	Published_year INT,
	Price NUMERIC(10,2),
	Stock INT
);
DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers( 
	Customer_Id SERIAL PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone VARCHAR(50),
	City VARCHAR(50),
	Country VARCHAR(150)
);
DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
	Order_Id SERIAL PRIMARY KEY,
	Customer_Id INT REFERENCES Customers(Customer_Id),
	Book_Id INT REFERENCES Books(Book_Id),
	Order_date DATE,
	Quantity INT,
	Total_amount NUMERIC(10,2)
);  
SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;
COPY Books(Book_Id, Title, Author, Genre, Published_year, Price, Stock)
FROM 'C:\Books.csv'
DELIMITER','
CSV HEADER;
COPY customers(Customer_Id, Name, Email, Phone, City, Country)
FROM 'C:\Customers.csv'
DELIMITER','
CSV HEADER;
COPY Orders(Order_Id, Customer_Id, Book_Id, Order_date, Quantity, Total_amount)
FROM 'C:\Orders.csv'
DELIMITER','
CSV HEADER;

--1) Retrieve all books in the 'Fiction' genre:
SELECT * FROM Books 
WHERE Genre = 'Fiction';

--2) Find books published after the year 1950:
SELECT * FROM Books
WHERE Published_year>1950;

--3) List all the customers from Canada:
SELECT * FROM Customers
WHERE Country = 'Canada';

--3) Show order place in November 2023:
SELECT * FROM Orders
WHERE Order_date BETWEEN '2023-09-01' AND '2023-09-30';

--4)Retrieve the total stock of books available:
SELECT SUM(Stock) AS Total_stock
FROM Books;

--5)Find the details of the most expensive book:
SELECT Book_Id,Title, Author, Genre, Published_year, Price, Stock
FROM Books ORDER BY Price DESC LIMIT 1;

--6)Show all customers who ordered more than 1 quantity of book:
 SELECT c.Name, c.Customer_id, o.Quantity
 FROM Customers c
 JOIN Orders o
 ON c.Customer_id = o.Customer_id
 WHERE o.Quantity>1;

 --7)Retrieve all orders where the total amount exceeds $20:
 SELECT * FROM Orders
 WHERE Total_amount>20;

 --8) List all the genre available in the books table:
 SELECT DISTINCT Genre FROM Books;

 --9)Find the book with the lowest stock:
 SELECT * FROM Books
 order by Stock ASC LIMIT 1;

 --10)Calculate the total revenue genereted from all orders:
 SELECT SUM(Total_amount) AS Revenue FROM Orders;

 --Advance Question:
 --1)Retrieve the total number of books sold for each genre:
  SELECT b.genre, SUM(o.quantity) AS total_books_sold
  FROM Books b
  JOIN Orders o
  ON b.book_id = o.book_id
  GROUP BY b.genre; 
  
--2)Find the average price of books in the "Fantasy" genre:
   SELECT genre, AVG(price) AS average_price
   FROM Books
   WHERE genre = 'Fantasy'
   GROUP BY genre;

--3)List customers who have placed at least 2 orders:
   SELECT c.customer_id, c.name, COUNT(o.order_id) AS total_order
   FROM Customers c
   JOIN Orders o
   ON c.customer_id = o.customer_id 
   GROUP BY c.customer_id, c.name 
   HAVING COUNT(o.order_id) >= 2
   ORDER BY c.customer_id ASC;

--4)Find the most frequently order book:
SELECT b.book_id, b.title, COUNT(o.order_id) AS order_count
FROM Books b
JOIN Orders o
ON b.book_id = o.book_id
GROUP BY b.book_id, b.title
ORDER BY COUNT(o.order_id) DESC LIMIT 1;

--5)Show the top 3 most expensive books of 'FANTASY' genre:
SELECT book_id, title, author, genre, price
FROM Books
WHERE genre = 'Fantasy'
ORDER BY price DESC LIMIT 3;

--6) Retrieve the total quantity of books sold by each author:
SELECT b.author, SUM(o.quantity) AS total_books_sold
FROM Books b
JOIN Orders o
ON b.book_id = o.book_id
GROUP BY b.author;
-- if a author wrote more than 1 book:
SELECT author, COUNT(*) AS number_of_books
FROM Books
GROUP BY author
HAVING COUNT(*) > 1;

--7)List the cities where customers who spend over $30 are located:
SELECT DISTINCT c.city, o.total_amount
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.total_amount > 30;

--8)Find the customer who spend the most on orders:
SELECT c.name, SUM(o.total_amount) AS total_spend
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY SUM(o.total_amount) DESC LIMIT 1;

--9)Calculate the stock remaining after fulfilling all orders:
SELECT b.book_id, b.title, b.stock,COALESCE(SUM(O.quantity)) AS order_quantity,
b.stock-COALESCE(SUM(O.quantity)) AS remaining_quantity
FROM Books b
JOIN Orders o
ON b.book_id = o.book_id
GROUP BY b.book_id ORDER BY b.book_id ASC;







  








