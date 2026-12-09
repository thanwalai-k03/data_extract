-- Q2: ลูกค้า 5 อันดับแรกตามยอดขาย พร้อมเมือง
select
    c.company,
    c.city,
    count(distinct (f.source_system, f.order_id)) as orders,
    round(sum(f.net_amount), 2) as revenue
from main_warehouse.fact_sales f
join main_warehouse.dim_customer c
    on c.customer_key = f.customer_key
group by c.customer_key, c.company, c.city
order by revenue desc, c.company
limit 5
