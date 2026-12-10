select mi.item_id, mi.name from menu_items mi left join order_items oi on mi.item_id =oi.item_id where oi.item_id is null;

sqlite> select o.order_id, o.customer_id from orders as o left join reviews as r on o.order_id = r.order_id where o.status = 'delivered' and r.review_id is null order by o.order_id;