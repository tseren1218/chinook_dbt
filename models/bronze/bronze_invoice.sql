select
    {{ chinook_col('InvoiceId') }} as invoice_id,
    {{ chinook_col('CustomerId') }} as customer_id,
    {{ chinook_col('InvoiceDate') }} as invoice_date,
    {{ chinook_col('BillingAddress') }} as billing_address,
    {{ chinook_col('BillingCity') }} as billing_city,
    {{ chinook_col('BillingState') }} as billing_state,
    {{ chinook_col('BillingCountry') }} as billing_country,
    {{ chinook_col('BillingPostalCode') }} as billing_postal_code,
    {{ chinook_col('Total') }} as invoice_total
from {{ source('chinook', 'invoice') }}
