select
    c.customer_id,
    c.customer_full_name,
    c.customer_type,
    c.company_name,
    c.email,
    c.city,
    c.state,
    c.country,
    c.support_rep_id,
    c.support_rep_name,
    coalesce(s.invoice_count, 0) as invoice_count,
    coalesce(s.lifetime_value, 0) as lifetime_value,
    s.first_invoice_date,
    s.last_invoice_date
from {{ ref('silver_customer') }} c
left join (
    select
        customer_id,
        count(*) as invoice_count,
        sum(invoice_total) as lifetime_value,
        min(invoice_date) as first_invoice_date,
        max(invoice_date) as last_invoice_date
    from {{ ref('silver_invoice') }}
    group by customer_id
) s
    on c.customer_id = s.customer_id
