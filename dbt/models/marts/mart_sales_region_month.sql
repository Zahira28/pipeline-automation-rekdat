select
    c.region,
    date_trunc('month', f.date_key) as month,
    sum(f.total_amount) as total_revenue
from {{ ref('fact_sales') }} f
join {{ ref('dim_customer') }} c using (customer_id)
group by 1, 2
order by 2, 1