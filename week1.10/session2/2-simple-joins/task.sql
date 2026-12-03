-- How many loyalty account holders are there in each tier? Show the tier and the count.
select count (*), tier 
from loyalty_accounts 
group by tier;
-- Show each order's ID next to the name of the restaurant it came from.
select order_id, name 
from orders, restaurants 
where orders.restaurant_id = restaurants.restaurant_id;
-- Show each menu item's name next to its restaurant's name.
select restaurants.name, menu_items.name 
from restaurants, menu_items 
where restaurants.restaurant_id = menu_items.restaurant_id;
-- Show each loyalty account's tier next to the customer's name.
select tier, name
from loyalty_accounts, customers
where customers.customer_id = loyalty_accounts.customer_id;
-- List all orders from Italian restaurants, newest first.
select order_id
from orders, restaurants
where restaurants.cuisine = 'Italian'
order by order_time desc;
-- Show every reward transaction with the reward's name instead of its ID.
select name
from rewards, reward_transactions
where rewards.reward_id = reward_transactions.reward_id;
-- How many menu items does each restaurant offer? Show the restaurant's name.

-- How many orders has each driver delivered? Show the driver's name, busiest first.

-- Which reward has been used the most? Show its name.

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
