-- Month-over-month revenue growth using LAG()
with monthly as (
    select ym, sum(revenue) as revenue
    from {{ ref('mart_monthly_revenue') }}
    group by ym
),

with_prev as (
    select
        ym,
        revenue,
        lag(revenue) over (order by ym) as prev_revenue
    from monthly
)

select
    ym,
    revenue,
    prev_revenue,
    revenue - prev_revenue as growth_abs,
    round((revenue - prev_revenue) / nullif(prev_revenue, 0) * 100, 2) as growth_pct
from with_prev
order by ym