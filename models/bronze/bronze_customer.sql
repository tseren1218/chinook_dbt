select
    {{ chinook_col('CustomerId') }} as customer_id,
    {{ chinook_col('FirstName') }} as first_name,
    {{ chinook_col('LastName') }} as last_name,
    {{ chinook_col('Company') }} as company_name,
    {{ chinook_col('Address') }} as address,
    {{ chinook_col('City') }} as city,
    {{ chinook_col('State') }} as state,
    {{ chinook_col('Country') }} as country,
    {{ chinook_col('PostalCode') }} as postal_code,
    {{ chinook_col('Phone') }} as phone,
    {{ chinook_col('Fax') }} as fax,
    {{ chinook_col('Email') }} as email,
    {{ chinook_col('SupportRepId') }} as support_rep_id
from {{ source('chinook', 'customer') }}
