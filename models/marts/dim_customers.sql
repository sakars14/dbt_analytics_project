
with base as (
  select * from {{ ref('stg_customers') }}
)
select
  customer_id,
  first_name || ' ' || last_name as full_name,
  state,
  signup_date,
  {{ months_between('signup_date', "current_date") }} as tenure_months
from base
