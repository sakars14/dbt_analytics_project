
with src as (
  select * from {{ ref('raw_order_items') }}
)
select
  cast(order_id as integer) as order_id,
  sku,
  cast(qty as integer) as qty,
  cast(unit_price as double) as unit_price
from src
