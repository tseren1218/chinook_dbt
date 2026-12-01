select
    e.employee_id,
    e.employee_full_name,
    e.job_title,
    count(distinct f.customer_id) as customer_count,
    count(distinct f.invoice_id) as invoice_count,
    cast(coalesce(sum(f.line_amount), 0) as decimal(12, 2)) as revenue
from {{ ref('gold_dim_employee') }} e
left join {{ ref('gold_fct_sales') }} f
    on e.employee_id = f.employee_id
group by
    e.employee_id,
    e.employee_full_name,
    e.job_title
