-- Grain: one row per invoice line.
select
    il.invoice_line_id,
    il.invoice_id,
    i.invoice_date,
    {{ year_of('i.invoice_date') }} as invoice_year,
    i.customer_id,
    c.support_rep_id as employee_id,
    il.track_id,
    i.billing_country,
    il.quantity,
    il.unit_price,
    il.line_amount
from {{ ref('silver_invoice_line') }} il
inner join {{ ref('silver_invoice') }} i
    on il.invoice_id = i.invoice_id
inner join {{ ref('silver_customer') }} c
    on i.customer_id = c.customer_id
