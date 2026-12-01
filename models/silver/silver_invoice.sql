select
    i.invoice_id,
    i.customer_id,
    cast(i.invoice_date as date) as invoice_date,
    i.billing_address,
    i.billing_city,
    i.billing_state,
    i.billing_country,
    i.billing_postal_code,
    cast(i.invoice_total as decimal(10, 2)) as invoice_total
from {{ ref('bronze_invoice') }} i
