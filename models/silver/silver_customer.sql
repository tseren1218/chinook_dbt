select
    c.customer_id,
    c.first_name,
    c.last_name,
    concat(concat(c.first_name, ' '), c.last_name) as customer_full_name,
    c.company_name,
    case
        when c.company_name is null then 'Individual'
        else 'Business'
    end as customer_type,
    lower(c.email) as email,
    c.phone,
    c.address,
    c.city,
    c.state,
    c.country,
    c.postal_code,
    c.support_rep_id,
    case
        when e.employee_id is null then null
        else concat(concat(e.first_name, ' '), e.last_name)
    end as support_rep_name
from {{ ref('bronze_customer') }} c
left join {{ ref('bronze_employee') }} e
    on c.support_rep_id = e.employee_id
