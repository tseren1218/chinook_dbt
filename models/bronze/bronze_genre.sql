select
    {{ chinook_col('GenreId') }} as genre_id,
    {{ chinook_col('Name') }} as genre_name
from {{ source('chinook', 'genre') }}
