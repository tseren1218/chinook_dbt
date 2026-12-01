select
    pt.playlist_id,
    p.playlist_name,
    pt.track_id
from {{ ref('bronze_playlist_track') }} pt
inner join {{ ref('bronze_playlist') }} p
    on pt.playlist_id = p.playlist_id
