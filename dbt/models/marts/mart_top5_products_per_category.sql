-- Top 5 products by revenue within each category
with product_revenue as (
    select
        p.category,
        p.product_id,
        p.product_name,
        sum(f.quantity)     as units_sold,
        sum(f.total_amount) as revenue
    from {{ ref('fact_sales') }}  f
    join {{ ref('dim_product') }} p on f.product_id = p.product_id
    group by all
)

select
    category,
    product_id,
    product_name,
    units_sold,
    revenue,
    row_number() over (partition by category order by revenue desc) as rank_in_category
from product_revenue
qualify row_number() over (partition by category order by revenue desc) <= 5
order by category, rank_in_category