select
    {{ chinook_col('EmployeeId') }} as employee_id,
    {{ chinook_col('LastName') }} as last_name,
    {{ chinook_col('FirstName') }} as first_name,
    {{ chinook_col('Title') }} as job_title,
    {{ chinook_col('ReportsTo') }} as manager_id,
    {{ chinook_col('BirthDate') }} as birth_date,
    {{ chinook_col('HireDate') }} as hire_date,
    {{ chinook_col('Address') }} as address,
    {{ chinook_col('City') }} as city,
    {{ chinook_col('State') }} as state,
    {{ chinook_col('Country') }} as country,
    {{ chinook_col('PostalCode') }} as postal_code,
    {{ chinook_col('Phone') }} as phone,
    {{ chinook_col('Fax') }} as fax,
    {{ chinook_col('Email') }} as email
from {{ source('chinook', 'employee') }}
