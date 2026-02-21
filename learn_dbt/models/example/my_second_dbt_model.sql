{{config(materialized='table')}}

-- Use the `ref` function to select from other model


select *From {{ref('my_first_dbt_model')}}