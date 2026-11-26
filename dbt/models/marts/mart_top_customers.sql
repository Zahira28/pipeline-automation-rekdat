select
    c.customer_id,
    c.customer_name,
    sum(f.total_amount) as total_spent
from {{ ref('fact_sales') }} f
join {{ ref('dim_customer') }} c using (customer_id)
group by 1, 2
order by total_spent desc
limit 10