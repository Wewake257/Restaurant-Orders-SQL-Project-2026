use restaurant_db;
-- 1 View the menu Itne table.
select * from menu_items;
-- 2 find the number of items on the menu.
select count(*) from menu_items;
-- 3 What are the least and the most expensive items on the menu.
select * from menu_items
Order by price;

Select * from menu_items
order by  price desc;
-- 4 How many Italian dishes are on the menu?
select count(*) from menu_items
where category ='Italian';
-- 5 What are the least and the most expensive Italian dishes on the menu?
Select *
from menu_items
where category='Italian'
order by price;
-- 6 How many dishes are in each category?
select category, count(menu_item_id) as  num_dishes
from menu_items
group by category;
-- 7 what is the avergae dish price within each category?
select category,avg(price) as  Avg_Price
from menu_items
group by category;

-- 8 View the order_ details table.
select * from order_details;
-- 9 What is the date range of the table?
select * from order_details
order by order_date;

select min(order_date), max(order_date) from order_details;

-- 10 How many orders were made within this date range?
select  count(Distinct order_id) from order_details;

-- 11 How many items were ordered within this date range?
select  count(*) from order_details;

-- 12 Which orders had the most number of items?
select order_id, count(item_id) as num_items
from order_details
group by order_id
order by num_items desc;
-- 13 How many orders had more than 12 items?
select count(*) from
(select order_id, count(item_id) as num_items
from order_details
group by order_id
having num_items >12) as num_orders;

-- OBJECTIVE 3 ANALYZE CUSTOMER BEHAVIOUR
-- 14 Combine the menu_items and the order_details tables into a single table
select * from menu_items;
select * from order_details;

select * 
from order_details od left join menu_items mi
	on od. item_id = mi.menu_item_id;
    
-- 15 What were the least and the most ordred items? what categorie were they i?
select item_name, count(order_details_id) as num_purchases
from order_details od left join menu_items mi
	on od. item_id = mi.menu_item_id
group by item_name

order by num_purchases desc;

select item_name, category, count(order_details_id) as num_purchases
from order_details od left join menu_items mi
	on od. item_id = mi.menu_item_id
group by item_name, category

order by num_purchases ;
-- 16 What were the top 5 orders that spent the most money?
select order_id, sum(price) as total_spend
from order_details od left join menu_items mi
	on od. item_id = mi.menu_item_id
group by order_id
order by total_spend desc
limit 5;

-- 17 View the details of the highest spend order. What insights can u gather from the
select category, count( item_id) as num_items
from order_details od left join menu_items mi
	on od. item_id = mi.menu_item_id
where order_id =440
group by category;



-- 18 View the details of the top 5 highest spend orders. What insights can you gather from
select  order_id , category, count( item_id) as num_items
from order_details od left join menu_items mi
	on od. item_id = mi.menu_item_id
where order_id in ( 440, 2075, 1957, 330, 2675)
group by order_id, category;

