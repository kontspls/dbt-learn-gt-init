select 
  customer_id, 
  COUNT(*) as count
from {{ ref('dim_customers') }}
group by customer_id
having COUNT(*) > 1
order by count desc