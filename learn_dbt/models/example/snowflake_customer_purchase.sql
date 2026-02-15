
{{config(materialized='table')}}

select c.c_custkey, c.c_name , c.c_nationkey as nation,
sum(o.o_totalprice) as total_order_price_per_cust 
from  snowflake_sample_Data.tpch_sf1.customer c left join  snowflake_sample_Data.tpch_sf1.orders o
on o.o_custkey = c.c_custkey
group by  c.c_custkey, c.c_name , c.c_nationkey
having sum(o.o_totalprice)>0