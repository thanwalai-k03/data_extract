-- Q3: ยอดขายของพนักงานแต่ละคน รายปี
select
    concat(e.first_name, ' ', e.last_name) as employee,
    cast(f.order_date_key // 10000 as integer) as year,
    round(sum(f.net_amount), 2) as revenue
from main_warehouse.fact_sales f
join main_warehouse.dim_employee e
    on e.employee_key = f.employee_key
group by
    e.employee_key,
    e.first_name,
    e.last_name,
    cast(f.order_date_key // 10000 as integer)
order by year, employee
