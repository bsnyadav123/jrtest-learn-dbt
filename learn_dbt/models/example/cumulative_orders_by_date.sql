{{ config(materialized='table')}}

WITH daily_sales
as 
  (  SELECT
    
    o_orderdate AS order_date,
    
    SUM(o_totalprice) AS daily_sales
    
    FROM "SNOWFLAKE_SAMPLE_DATA"."TPCH_SF1"."ORDERS"
    
    GROUP BY o_orderdate
),

cumulative AS (

SELECT

order_date,

daily_sales,

SUM(daily_sales) OVER (

ORDER BY order_date

ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW

) AS cumulative_sales

FROM daily_sales

)

SELECT *

FROM cumulative ORDER BY order_date