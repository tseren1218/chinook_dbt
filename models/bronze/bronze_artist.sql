select
    {{ chinook_col('ArtistId') }} as artist_id,
    {{ chinook_col('Name') }} as artist_name
from {{ source('chinook', 'artist') }}
