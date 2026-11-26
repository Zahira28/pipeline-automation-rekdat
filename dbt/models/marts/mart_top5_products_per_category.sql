select * from (
    select
        p.category,
        p.product_name,
        sum(f.total_amount) as total_revenue,
        row_number() over (
            partition by p.category
            order by sum(f.total_amount) desc
        ) as rnk
    from {{ ref('fact_sales') }} f
    join {{ ref('dim_product') }} p using (product_id)
    group by 1, 2
) t
where rnk <= 5