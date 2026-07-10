-- 1. Top 10 sellers by total revenue
select
    s.seller_id,
    s.seller_city,
    s.seller_state,
    round(sum(f.price)::numeric, 2) as total_revenue
from fact_orders f
join dim_sellers s on f.seller_id = s.seller_id
group by s.seller_id, s.seller_city, s.seller_state
order by total_revenue desc
limit 10;

-- 2. Average delivery time by state
select
    c.customer_state,
    round(avg(
        cast(f.order_delivered_customer_date as timestamp) -
        cast(f.order_purchase_timestamp as timestamp)
    ), 2) as avg_delivery_days
from fact_orders f
join dim_customers c on f.customer_id = c.customer_id
where f.order_delivered_customer_date is not null
group by c.customer_state
order by avg_delivery_days;

-- 3. Monthly revenue trend
select
    d.year,
    d.month,
    round(sum(f.payment_value)::numeric, 2) as monthly_revenue,
    count(distinct f.order_id) as total_orders
from fact_orders f
join dim_date d on f.order_date = d.date_day
group by d.year, d.month
order by d.year, d.month;

-- 4. Review score vs delivery delay
select
    f.review_score,
    round(avg(
        cast(f.order_delivered_customer_date as timestamp) -
        cast(f.order_estimated_delivery_date as timestamp)
    ), 2) as avg_delay_days
from fact_orders f
where f.review_score is not null
and f.order_delivered_customer_date is not null
group by f.review_score
order by f.review_score;

-- 5. Top 5 product categories by revenue
select
    p.product_category_name,
    round(sum(f.price)::numeric, 2) as total_revenue,
    count(distinct f.order_id) as total_orders
from fact_orders f
join dim_products p on f.product_id = p.product_id
where p.product_category_name is not null
group by p.product_category_name
order by total_revenue desc
limit 5;