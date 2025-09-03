
with src as (
  select * from {{ ref('raw_orders') }}
)
select
  cast(order_id as integer) as order_id,
  cast(customer_id as integer) as customer_id,
  cast(order_date as date) as order_date,
  lower(status) as status,
  cast(amount as double) as amount
from src
