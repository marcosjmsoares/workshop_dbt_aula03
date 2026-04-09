
with sources as (

select * from {{source('northwinddb', 'orders_new')}}

) 

select 
    order_id,
    ORDER_DATE,
    customer_id,
    status,
    amount,
    country_code
FROM
    sources