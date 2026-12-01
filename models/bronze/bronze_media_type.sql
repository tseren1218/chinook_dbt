select
    {{ chinook_col('MediaTypeId') }} as media_type_id,
    {{ chinook_col('Name') }} as media_type_name
from {{ source('chinook', 'media_type') }}
