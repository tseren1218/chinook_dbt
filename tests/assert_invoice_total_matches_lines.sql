-- Invoice header totals must equal the sum of their line amounts.
select
    i.invoice_id,
    i.invoice_total,
    l.line_total
from {{ ref('silver_invoice') }} i
inner join (
    select
        invoice_id,
        sum(line_amount) as line_total
    from {{ ref('silver_invoice_line') }}
    group by invoice_id
) l
    on i.invoice_id = l.invoice_id
where abs(i.invoice_total - l.line_total) > 0.01
