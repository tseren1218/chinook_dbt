select
    {{ chinook_col('TrackId') }} as track_id,
    {{ chinook_col('Name') }} as track_name,
    {{ chinook_col('AlbumId') }} as album_id,
    {{ chinook_col('MediaTypeId') }} as media_type_id,
    {{ chinook_col('GenreId') }} as genre_id,
    {{ chinook_col('Composer') }} as composer,
    {{ chinook_col('Milliseconds') }} as duration_ms,
    {{ chinook_col('Bytes') }} as file_size_bytes,
    {{ chinook_col('UnitPrice') }} as unit_price
from {{ source('chinook', 'track') }}
