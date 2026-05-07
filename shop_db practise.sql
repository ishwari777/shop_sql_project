# SQL Basic project :

create database shop_db; 
use  shop_db;
show databases; # shows databases
show tables from temp1; # shows tables from particular db
show tables; # shows tables from wroking db

create table customers (
customer_id int primary key ,
cname varchar(50),
city varchar(50) );

create table products (
product_id int primary key,
pname varchar(50),
price int 
);

create table orders(
order_id int primary key,
customer_id int ,
order_date date
);

create table order_items(
order_id_item int primary key,
order_id int,
product_id int,
quantity int
);


INSERT INTO customers VALUES
(1, 'Amit', 'Pune'),
(2, 'Riya', 'Mumbai'),
(3, 'John', 'Delhi');

INSERT INTO products VALUES
(101, 'iPhone14', 80000),
(102, 'Samsung S22', 70000),
(103, 'Laptop', 60000);

INSERT INTO orders VALUES
(1, 1, '2024-01-10'),
(2, 2, '2024-02-15'),
(3, 1, '2024-03-01');

INSERT INTO order_items VALUES
(1, 1, 101, 1),
(2, 1, 103, 1),
(3, 2, 102, 2),
(4, 3, 101, 1);

delete from order_items 
where order_id_item in (12,13,14);

truncate  table order_items ;

select * from order_items;

#show all customers
select * from customers;
select distinct(cname) from customers;
select cname , city from customers;

#show customer from pune -
select cname , city from customers 
where city= 'pune';
select cname , city from customers 
where city in ('Pune', 'Mumbai');

# show products with price >60000
select *from products;
select pname , price from products 
where price>60000;

# show products between 60000 and 80000
select pname , price from products 
where price between 60000 and 80000;
select pname , price from products 
where price >= 60000  <=80000 ;

# show customers who's names starts with A -
select customer_id , cname from customers
where cname like "A%";
select customer_id , cname from customers
where cname like "____";
# is null , is not null
select customer_id , cname from customers
where cname is  null;

# show distinct cities-
select distinct(city) from customers;

# show first two products-
select *from products;
select pname , price from products 
where price >=60000
order by price asc 
limit 2;
# offset take 2 , skip 2always used with order by
select pname , price from products 
where price >=60000
order by price asc 
limit 2;
#limit 1,2;
#limit 2 offset 1;

#Find product names containing phones-
select distinct(pname) from products
where pname like '%phone%';

select distinct(pname) from products
where pname = 'iphone14';

# insert a new customer 
INSERT INTO customers (customer_id, cname, city)
VALUES (4, 'Neha', 'Pune');
select * from customers;

# update laptop price to 65000
update products
set price = 65000
where pname ='Laptop';
select * from products;
# to check if updated 
select * from products where pname= 'laptop';
# where is used with update to update many rows by putting the condition
# for all rows 
update products
set price = 65000;

# delete customer with id 3 
delete from customers 
where customer_id =3;


# Alter to modify table structure
alter table customers 
add cphone int;
select * from customers;
# used to modify  column datatype
alter table customers 
modify cphone float;
# rename column name
alter table customers
rename  column cphone to  custphones;
# drop column
alter table customers 
drop column city;

# count total no of customsers , count used to count the no of rows or values in the table
select count(cname) from customers; # gives rows of particular column it ignores null values
select count(*) from customers;  # counts all rows includes null values
select count(distinct city) from customers ; # counts rows with no duplicates includes unique values 

# Avg
select avg(price) from products;
select avg(price) as total_price from products;
# sum 
select sum(price) from products;
select sum(quantity) from order_items;
select sum(quantity) as Total_count from order_items; # with the use of as can change the column name 
# min and max
select min(price) , max(price) from products;

# Group by- used to group the data using aggregate functions
# find total quantity per product 
select sum(quantity) as Total_quantity , order_id , product_id from order_items
group by order_id, product_id;
# you can write the  group  by column names in starting or end 
select  order_id , product_id  , sum(quantity) as Total_quantity from order_items
group by order_id, product_id;
select avg(price) as total_price , product_id from products
group by product_id;
select  max(price) product_id from products
group by product_id;

# group by with count , always use count(*)  if numerical data you can use particular column and mentioned group columns first
select customer_id ,count(*) from customers
group by customer_id;
select count(*) customer_id from customers
group by customer_id;

#having clause- The HAVING clause is used to filter the results of a GROUP BY query.
select count(quantity) as Total_quantity , order_id , product_id from order_items
group by order_id, product_id
having count(quantity) >4 ;


# joins 
# inear join , left join , right join , exclusively  left and right joins 
#outer join -  union(left+right), full outer join union all(left+right)
# cross joins and self join and subqueries 

SELECT * FROM customers;
select distinct(pname) from products;
select * from products;
select *from orders;
select * from order_items;