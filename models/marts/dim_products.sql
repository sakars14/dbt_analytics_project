
with items as (
  select sku, min(order_id) as first_seen_order
  from {{ ref('stg_order_items') }}
  group by 1
)
select
  sku,
  first_seen_order
from items
