select
    e.employee_id,
    e.first_name,
    e.last_name,
    concat(concat(e.first_name, ' '), e.last_name) as employee_full_name,
    e.job_title,
    e.manager_id,
    case
        when m.employee_id is null then null
        else concat(concat(m.first_name, ' '), m.last_name)
    end as manager_full_name,
    cast(e.birth_date as date) as birth_date,
    cast(e.hire_date as date) as hire_date,
    lower(e.email) as email,
    e.phone,
    e.city,
    e.state,
    e.country
from {{ ref('bronze_employee') }} e
left join {{ ref('bronze_employee') }} m
    on e.manager_id = m.employee_id
