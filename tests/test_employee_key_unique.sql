-- Test: employee_key debe ser único
select employee_key, count(*) as cnt
from {{ ref('dim_employees') }}
group by employee_key
having cnt > 1