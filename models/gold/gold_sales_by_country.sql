select
    f.billing_country,
    count(distinct f.customer_id) as customer_count,
    count(distinct f.invoice_id) as invoice_count,
    sum(f.quantity) as tracks_sold,
    cast(sum(f.line_amount) as decimal(12, 2)) as revenue,
    cast(sum(f.line_amount) / count(distinct f.invoice_id) as decimal(12, 2)) as avg_invoice_value
from {{ ref('gold_fct_sales') }} f
group by f.billing_country
