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