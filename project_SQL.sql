drop table if exists books;
create table books(
	Book_ID serial primary key,
	Title varchar(100),
	Author varchar(100),
	Genre varchar(50),
	Published_Year int,
	Price  numeric(10,2),
	Stock int
);

create table customers (
 	Customer_ID serial primary key,
	Name varchar(100),
	Email text,
	Phone integer,
	City varchar(100),
	Country varchar(100)

);

create table orders(
order_ID serial primary key,
Customer_ID int ,
Book_ID int,
order_Date date,
Quantity int,
Total_Amount numeric(10,2)
);

 select * from Books;
 select * from Customers;
 select * from Orders;

 copy Books(Book_ID,Title,Author,Genre,Published_Year,Price,Stock)
 from '‪F:\Books.csv'
csv header;

select * from Books;


 copy Customers(Customer_ID,Name,Email,Phone,City,Country)
 from 'F:\Customers.csv'
 Csv header;

select * from Customers;

 copy orders(Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount)
 FROM 'F:\Orders.csv'
 csv header;

 select * from orders;

                    --some basic queries:

 --1. retrieve all the books in he "Fiction" genre

 		select * from Books
		where genre='Fiction';
		
--2 book published after 1950

		select * from books
		where published_year>1950;
		
--3 all customers from canada	

        select * from customers
		where country='Canada';
		
--4 order placed in November 2023

		select * from orders
		where order_date between '2023-11-01'
		and '2023-11-30';
		
--5 total stock of books available 

		select sum(stock) as total_stock from books;
		
--6 details of the most expensive book
		
		select max(price ) as maximum_price from books;

		select * from books order by price desc limit 1;

--7 all the customer who order more than 1 quantity

		select * from orders
		where Quantity>1;

--8 all the orders  where total amount exceeds $20

        select * from orders
		where total_amount>20;

--9 all the genre available in the books table

        select distinct genre 
		from books;
--10 lowest stock
		select min(stock) from books;

		select * from books order by stock asc limit 10;

--11 total revenue generated from all orders

		select  sum( total_amount) as total_revenue from orders ;
		
		
			        	-- ADVANCE Query:

--1 total number of books sold in each genre 

     select b.genre,sum( o.quantity)
	 from orders o
	 inner join books b on o.book_id=b.book_id
	 group by genre;

--2 average price of book in "fantasy" genre

	select avg(price) from books
	where genre='fantasy';

--3 customer who have placed at least two order

	select c.name ,o.quantity
	from orders o
	join customers c on c.customer_id=o.customer_id
	where quantity>=2;

               --or

    select customer_id ,count( order_id) as order_count
	from orders
	group by customer_id
	having count(order_id)>=2;
		

--4 most frequently order book 

    select  o.book_id ,b.title, count(o.order_id) as order_count 
	from orders o
	join books b on o.book_id=b.book_id
	group by o.book_id , b.title
	order by order_count desc limit 1;
	

--5 top 3 expensive  book from "fantasy " genre

	select * from books
	where genre='Fantasy'
     order by price desc limit 3;
	 
--6 total number of book sold by each authors
	
	select b.author,sum(o.quantity)
	from orders o
	join  books b on o.book_id=b.book_id
	group by b.author;
	
--7 cities where customer who spent over $30 are located

	select distinct c.city,total_amount 
	from orders o
	join customers c on o.customer_id=c.customer_id
	where o.total_amount>30;	

--8 customer who spent the most on order

	select c.customer_id,c.name,sum(o.total_amount) as total_spent
	from orders o
	join customers c on o.customer_id=c.customer_id
	group by c.customer_id,c.name
	order by total_spent desc 3;

--9 calculate stock remaining after fullfilling all the orders
	
	select b.book_id,b.title,b.stock, coalesce (sum(o.quantity),0) as order_quantity,
	b.stock-coalesce(sum(o.quantity),0) AS remaning
	from books b 
	left join orders o on b.book_id = o.book_id
	group by b.book_id order by b.book_id;
		 