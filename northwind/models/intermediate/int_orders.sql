{{config(
    materialized='view'
)}}

with orders_cte as (
    select
        order_id,
        ORDER_DATE,
        customer_id,
        status,
        amount,
        country_code
    from {{ ref('sg_orders_new')}}
),
 
customers_cte as (
    select
        customer_id,
        name
    from {{ ref('sg_customers_new')}}
)

select 
    o.order_id,
    o.order_date,
    o.customer_id,
    c.name as customer_name,
    o.status,
    o.amount,
    o.country_code
from orders_cte o
join customers_cte c on o.customer_id = c.customer_id