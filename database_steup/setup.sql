create database food_delivery;
use food_delivery;
select database();
create table customers( customer_id int primary key auto_increment,customer_name varchar(100) not null,city varchar(50),signup_date date,phone varchar(15));
create table restaurants( restaurant_id int primary key auto_increment,restaurant_name varchar(100) not null,city varchar(50),cuisine varchar(50),rating decimal(2,1));
create table menu_items(item_id int primary key auto_increment,item_name varchar(100) not null,category varchar(50),price decimal(10,2));
create table orders( 
order_id int primary key auto_increment,customer_id int,restaurant_id int,order_date datetime,order_status varchar(50),
foreign key(customer_id)references customers(customer_id),
foreign key(restaurant_id)references restaurants(restaurant_id));
create table order_items( order_item_id int primary key auto_increment,order_id int,item_id int,quantity int,unit_price decimal(10,2),
foreign key(order_id)references orders(order_id),
foreign key(item_id)references menu_items(item_id));
create table deliveries( delivery_id int primary key auto_increment,order_id int,delivery_partner varchar(100),pickup_time datetime,delivered_time datetime,delivery_status varchar(30),
foreign key(order_id)references orders(order_id));
create table payments(payment_id int primary key auto_increment,order_id int,payment_method varchar(30),payment_amount decimal(10,2),payment_status varchar(30),
foreign key(order_id)references orders(order_id));
show tables;
DESC Customers;
DESC Restaurants;
DESC Menu_Items;
DESC Orders;
DESC Order_Items;
DESC Deliveries;
DESC Payments;