{{ config(
    materialized='table',
    schema='marts',
    database='analytics'
) }}

select
    transaction_date,
    sum(amount) as daily_revenue,
    count(distinct customer_id) as daily_customers
from {{ ref('stg_transactions') }}  
group by transaction_date
