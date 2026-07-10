 select distinct
    cast(order_purchase_timestamp as timestamp) ::date as date_day,
    extract(year from cast(order_purchase_timestamp as timestamp)) as year,
    extract(month from cast(order_purchase_timestamp as timestamp)) as month,
    extract(day from cast(order_purchase_timestamp as timestamp)) as day,
    extract(dow from cast(order_purchase_timestamp as timestamp)) as day_of_week
from {{ ref('stg_orders') }}
where order_purchase_timestamp is not null