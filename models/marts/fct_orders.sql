
with o as (
  select * from {{ ref('stg_orders') }}
),
i as (
  select order_id,
         sum(qty) as item_count,
         sum(qty * unit_price) as gmv
  from {{ ref('stg_order_items') }}
  group by 1
),
joined as (
  select
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    coalesce(i.item_count, 0) as item_count,
    coalesce(i.gmv, o.amount) as gmv
  from o
  left join i using (order_id)
)
select * from joined
