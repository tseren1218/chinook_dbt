select
    t.track_id,
    t.track_name,
    t.album_id,
    al.album_title,
    al.artist_id,
    ar.artist_name,
    t.genre_id,
    coalesce(g.genre_name, 'Unknown') as genre_name,
    t.media_type_id,
    coalesce(mt.media_type_name, 'Unknown') as media_type_name,
    t.composer,
    t.duration_ms,
    cast(t.duration_ms / 60000.0 as decimal(10, 2)) as duration_minutes,
    t.file_size_bytes,
    cast(t.unit_price as decimal(10, 2)) as unit_price
from {{ ref('bronze_track') }} t
inner join {{ ref('bronze_album') }} al
    on t.album_id = al.album_id
inner join {{ ref('bronze_artist') }} ar
    on al.artist_id = ar.artist_id
left join {{ ref('bronze_genre') }} g
    on t.genre_id = g.genre_id
left join {{ ref('bronze_media_type') }} mt
    on t.media_type_id = mt.media_type_id
