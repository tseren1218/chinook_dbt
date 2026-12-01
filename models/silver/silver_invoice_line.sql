select
    il.invoice_line_id,
    il.invoice_id,
    il.track_id,
    cast(il.unit_price as decimal(10, 2)) as unit_price,
    il.quantity,
    cast(il.unit_price * il.quantity as decimal(10, 2)) as line_amount
from {{ ref('bronze_invoice_line') }} il
