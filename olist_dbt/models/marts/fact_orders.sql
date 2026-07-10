select
    o.order_id,
    o.customer_id,
    oi.product_id,
    oi.seller_id,
    cast(o.order_purchase_timestamp as date) as order_date,
    o.order_status,
    oi.price,
    oi.freight_value,
    p.payment_value,
    p.payment_type,
    r.review_score,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date
from {{ ref('stg_orders') }} o
left join {{ ref('stg_order_items') }} oi on o.order_id = oi.order_id
left join {{ ref('stg_payments') }} p on o.order_id = p.order_id
left join {{ ref('stg_reviews') }} r on o.order_id = r.order_id