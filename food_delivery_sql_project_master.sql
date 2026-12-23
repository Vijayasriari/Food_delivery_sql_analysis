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
select * from customers;
select(select count(*) from customers)as customers,(select count(*) from restaurants) as restaurants,(select count(*) from menu_items)as menu_items,(select count(*) from orders)as orders,(select count(*) from order_items)as order_items,(select count(*) from deliveries )as deliveries,(select count(*) from payments)as payments;
select * from deliveries limit 5;
create table deliveries_stagging( delivery_id int,order_id int ,delivery_partner varchar(50),pickup_time varchar(30),delivered_time varchar(30),delivery_status varchar(30));
select count(*) from deliveries;
insert into deliveries(delivery_id,order_id,delivery_partner,pickup_time,delivered_time,delivery_status) select delivery_id,order_id,nullif(trim(delivery_partner),''),
str_to_date(nullif(trim(pickup_time),''),'%d-%m-%Y %H:%i'), str_to_date(nullif(trim(delivered_time),''),'%d-%m-%Y %H:%i'),delivery_status from deliveries_stagging;
select count(*) as total_deliveries from deliveries;
select * from deliveries limit 5;
select customer_id, count(*) as duplicates from customers group by customer_id having count(*)>1;
select restaurant_id,count(*) as duplicates from restaurants group by restaurant_id having duplicates >1;
select item_id,count(*) as dupliactes from menu_items group by item_id having count(*)>1;
select payment_id,count(*) as dupliactes from payments group by payment_id having count(*)>1;
select count( *) from customers where phone is null;

select count(*) from customers where phone='';
select * from deliveries where delivered_time <pickup_time ;
select d.delivery_id,d.order_id,o.order_date,d.pickup_time from deliveries d join orders o on d.order_id=o.order_id
where d.pickup_time<o.order_date;
select delivery_id,order_id,pickup_time, delivered_time ,timestampdiff(minute,pickup_time,delivered_time)from deliveries where pickup_time is not null and delivered_time is not null;
select distinct order_status from orders;
select distinct payment_status from payments;
select distinct payment_method from payments;
select distinct delivery_status from deliveries;
select * from order_items where quantity<=0;
select o.* from orders o left join customers c on o.customer_id=c.customer_id where c.customer_id is null;
select o.* from orders o left join restaurants r on o.restaurant_id=r.restaurant_id where r.restaurant_id is null;
select d.* from deliveries d left join orders o on d.order_id=o.order_id where o.order_id is null;
select count(*)  as total_customer from orders;
select sum(quantity * unit_price)as revenue from order_items;
select o.order_status,sum(oi.quantity*oi.unit_price) as revenue from orders o join order_items oi on o.order_id=oi.order_id group by o.order_status;
select o.order_status,sum(oi.quantity*oi.unit_price)as revenue from orders o join order_items oi on o.order_id=oi.order_id where o.order_status='delivered';
select order_status, count(*) as total_order from orders group by order_status;
select round(count(case when order_status='cancelled' then 1 end)*100.0/count(*),1) as cancellation_rate from orders;
select round(count(case when order_status='delivered' then 1 end)*100.0/count(*),2)as success_rate from orders;
select round(sum(oi.quantity*oi.unit_price)/count(distinct o.order_id),2)as aov from orders o join order_items oi on o.order_id=oi.order_id where o.order_status='delivered';
select monthname(o.order_date)as month_name,month(o.order_date)as month_number,sum(oi.quantity*oi.unit_price)as revenue from orders o join order_items oi on o.order_id=oi.order_id where o.order_status='delivered' group by monthname(o.order_date),month(o.order_date)order by month_number;
select r.restaurant_name,sum(oi.quantity*oi.unit_price)as revenue from restaurants r join orders o on r.restaurant_id=o.restaurant_id join order_items oi on o.order_id=oi.order_id where o.order_status='delivered' group by r.restaurant_id,r.restaurant_name order by revenue desc limit 5;
select c.customer_name,sum(oi.quantity*oi.unit_price)as spent from customers c join orders o on c.customer_id=o.customer_id join order_items oi on o.order_id=oi.order_id where order_status='delivered' group by c.customer_name,c.customer_id order by spent desc limit 5;
select p.payment_method,count(*) as total_payments,sum(p.payment_amount)as total_amount from payments p join orders o on p.order_id=o.order_id where o.order_status='delivered' and p.payment_status='paid' group by p.payment_method order by total_payments desc;
select round(avg(timestampdiff(minute,pickup_time,delivered_time)),2)from deliveries where delivery_status='delivered'and pickup_time is not null and delivered_time is not null;
select r.city,round(avg(timestampdiff(minute,d.pickup_time,d.delivered_time)),2)as avg_time from deliveries d join orders o on d.order_id=o.order_id join restaurants r on o.restaurant_id=r.restaurant_id where d.delivery_status='delivered'and d.pickup_time is not null and d.delivered_time is not null group by r.city order by avg_time;
select r.restaurant_name,count(o.order_id)as cancelled_orders from restaurants r join orders o on r.restaurant_id=o.restaurant_id where o.order_status='cancelled' group by r.restaurant_id,r.restaurant_name order by cancelled_orders desc;
select delivery_status,count(*) as total_deliveries from deliveries group by delivery_status order by total_deliveries desc;
select payment_status,count(*)as total_payments,sum(payment_amount)as amount from payments group by payment_status order by total_payments desc;
select delivery_status,count(*) as total from deliveries where delivery_status='delivered';
with delivered_orders as(select order_id,customer_id,restaurant_id,order_status from orders where order_status='delivered')select count(*) as total_delivered_orders from delivered_orders;
with cancelled_orders as(select order_id,customer_id,order_status from orders where order_status='cancelled')select count(*) as total_orders_cancelled from cancelled_orders;
with delivered_sales as(select order_status, sum(quantity*unit_price)as revenue from order_items where order_status='delivered')select o.order_id ,o.order_status from orders o join order_items oi on o.order_id=oi.order_id where order_status='delivered' group by order_id ;
with delivered_sales as(select o.order_id,oi.quantity,oi.unit_price from orders o join order_items oi on o.order_id=oi.order_id where o.order_status='delivered')select round(sum(quantity*unit_price),2)as total_delivered_revenue from delivered_sales;
with customer_sales as (select c.customer_id,c.customer_name,sum(oi.quantity*oi.unit_price)as spent from customers c join orders o on c.customer_id=o.customer_id join order_items oi on o.order_id=oi.order_id 
where o.order_status='delivered' group by c.customer_id,c.customer_name)
select customer_name,spent from customer_sales order by spent desc limit 3;
with order_counts as(Select restaurant_id,count(*)as total_orders from orders group by restaurant_id),restaurant_revenue as (select o.restaurant_id,sum(oi.quantity*oi.unit_price)as revenue from orders o join order_items oi on o.order_id=oi.order_id where o.order_status='delivered' group by o.restaurant_id)
select r.restaurant_name,oc.total_orders,coalesce(rr.revenue,0)as total_revenue from restaurants r left join order_counts oc on r.restaurant_id=oc.restaurant_id left join restaurant_revenue rr on r.restaurant_id=rr.restaurant_id order by revenue desc;
select c.customer_name,sum(oi.quantity*oi.unit_price)as spent,row_number()over(order by sum(oi.quantity*oi.unit_price)desc)as row_num from customers c join orders o on c.customer_id=o.customer_id join order_items oi on o.order_id=oi.order_id where order_status='delivered' group by c.customer_id,c.customer_name;

with customer_sales as (select c.customer_id,c.customer_name,sum(oi.quantity*oi.unit_price)as spent from customers c join orders o on c.customer_id=o.customer_id join order_items oi on o.order_id=oi.order_id where o.order_status='delivered' group by c.customer_id,c.customer_name)select customer_name,spent,case when spent>=20000 then 'high value' when spent>=10000 then'med value' else'low value'end as customer_category from customer_sales order by spent desc;
