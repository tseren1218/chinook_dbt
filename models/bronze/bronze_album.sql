select
    {{ chinook_col('AlbumId') }} as album_id,
    {{ chinook_col('Title') }} as album_title,
    {{ chinook_col('ArtistId') }} as artist_id
from {{ source('chinook', 'album') }}
