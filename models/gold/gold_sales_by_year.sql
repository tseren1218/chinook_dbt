select
    f.invoice_year,
    count(distinct f.invoice_id) as invoice_count,
    count(distinct f.customer_id) as customer_count,
    sum(f.quantity) as tracks_sold,
    cast(sum(f.line_amount) as decimal(12, 2)) as revenue
from {{ ref('gold_fct_sales') }} f
group by f.invoice_year
