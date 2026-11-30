select restaurant_id, count (*) from menu_items group by restaurant_id;
select count(*), count(driver_id) from orders;

select distinct cuisine, count (*) from restaurants group by cuisine;
select restaurant_id, count (*) from menu_items group by restaurant_id;
select restaurant_id, round(avg(price),2) from menu_items group by restaurant_id;