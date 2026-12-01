select
    {{ chinook_col('PlaylistId') }} as playlist_id,
    {{ chinook_col('Name') }} as playlist_name
from {{ source('chinook', 'playlist') }}
