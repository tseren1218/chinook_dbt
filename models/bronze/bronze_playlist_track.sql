select
    {{ chinook_col('PlaylistId') }} as playlist_id,
    {{ chinook_col('TrackId') }} as track_id
from {{ source('chinook', 'playlist_track') }}
