select
    t.track_id,
    t.track_name,
    t.album_id,
    t.album_title,
    t.artist_id,
    t.artist_name,
    t.genre_name,
    t.media_type_name,
    t.composer,
    t.duration_minutes,
    t.unit_price,
    coalesce(p.playlist_count, 0) as playlist_count
from {{ ref('silver_track') }} t
left join (
    select
        track_id,
        count(distinct playlist_id) as playlist_count
    from {{ ref('silver_playlist_track') }}
    group by track_id
) p
    on t.track_id = p.track_id
