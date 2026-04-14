CREATE DATABASE customer_behavior;

select * from customer limit 10;

select gender, sum(purchase_amount) as total_revenue_generated from customer
group by gender;

select customer_id, purchase_amount from customer
where discount_applied='Yes' and  purchase_amount > (
select avg(purchase_amount) from customer
);

select item_purchased as Products, round(avg(review_rating),2) as "Average Product Ratings" from customer
group by item_purchased
order by avg(review_rating) desc
limit 5;

select shipping_type, round(avg(purchase_amount),2) as "Avg Purchase Amount" from customer
group by shipping_type
having shipping_type in ("Standard","Express");

select subscription_status, count(customer_id) as "Total Customers", round(avg(purchase_amount),2) as "Average Spend", sum(purchase_amount) as "Total Revenue" from customer
group by subscription_status;

select item_purchased, round(sum(case when discount_applied = "Yes" then 1 else 0 end)/count(*) * 100,2) as discount_rate from customer
group by item_purchased
order by discount_rate desc
limit 5;

with customer_type as (
select customer_id, previous_purchases,
case
	when previous_purchases = 1 then 'New'
    when previous_purchases between 2 and 10 then 'Returning'
    else 'Loyal'
	end as customer_segment
from customer)

select customer_segment, count(*) as 'No. of customers' from customer_type
group by customer_segment;

select category, item_purchased,count(item_purchased) from customer
group by category, item_purchased
order by count(item_purchased) desc
limit 3;

select category, item_purchased,count(item_purchased) from customer
group by category, item_purchased
order by count(item_purchased) desc;

with cte as(
select category, item_purchased, count(item_purchased) as total_orders,
row_number() over(partition by category order by count(item_purchased) desc) as item_rank
from customer
group by category, item_purchased
)

select item_rank, category, item_purchased, total_orders from cte
where item_rank <= 3;