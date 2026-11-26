select
    p.category,
    p.product_name,
    sum(f.total_amount) as revenue,
    sum(f.quantity) as qty
from {{ ref('fact_sales') }} f
join {{ ref('dim_product') }} p on f.product_id = p.product_id
group by 1, 2
qualify row_number() over (
    partition by p.category
    order by sum(f.total_amount) desc
) <= 5
order by 1, 3 desc