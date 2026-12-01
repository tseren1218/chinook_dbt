select
    {{ chinook_col('InvoiceLineId') }} as invoice_line_id,
    {{ chinook_col('InvoiceId') }} as invoice_id,
    {{ chinook_col('TrackId') }} as track_id,
    {{ chinook_col('UnitPrice') }} as unit_price,
    {{ chinook_col('Quantity') }} as quantity
from {{ source('chinook', 'invoice_line') }}
