with m as (
    select
        date_trunc('month', date_key) as month,
        sum(total_amount) as revenue
    from {{ ref('fact_sales') }}
    group by 1
)
select
    month,
    revenue,
    lag(revenue) over (order by month) as prev_revenue,
    round(
        (revenue - lag(revenue) over (order by month))
        / nullif(lag(revenue) over (order by month), 0) * 100, 2
    ) as growth_pct
from m
order by month