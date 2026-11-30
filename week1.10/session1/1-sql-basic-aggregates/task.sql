select count (*) from restaurants;
select max(price) from menu_items;
select min(price) from menu_items;
select round(avg(price),2) from menu_items;
select count (*) from menu_items where is_vegetarian = 1;
select sum (delivery_fee) from orders;
select count (*) from orders where order_time like '2026-11-%';
select count(*) from customers;
select count(phone) from customers;
-- count(phone) selects all the customers where customer's phone id isnt null
