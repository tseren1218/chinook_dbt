select
    t.genre_name,
    count(distinct f.invoice_id) as invoice_count,
    sum(f.quantity) as tracks_sold,
    cast(sum(f.line_amount) as decimal(12, 2)) as revenue
from {{ ref('gold_fct_sales') }} f
inner join {{ ref('gold_dim_track') }} t
    on f.track_id = t.track_id
group by t.genre_name
