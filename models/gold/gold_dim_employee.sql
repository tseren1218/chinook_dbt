select
    e.employee_id,
    e.employee_full_name,
    e.job_title,
    e.manager_id,
    e.manager_full_name,
    e.hire_date,
    e.city,
    e.country
from {{ ref('silver_employee') }} e
