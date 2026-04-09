
with sources as (

select * from {{source('northwinddb', 'customers_new')}}

) 

select 
    id as customer_id,
    name,
    email
FROM
    sources