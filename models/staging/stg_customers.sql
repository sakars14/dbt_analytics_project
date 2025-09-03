
with src as (
  select * from {{ ref('raw_customers') }}
)
select
  cast(customer_id as integer) as customer_id,
  initcap(first_name) as first_name,
  initcap(last_name) as last_name,
  lower(email) as email,
  state,
  cast(signup_date as date) as signup_date
from src
