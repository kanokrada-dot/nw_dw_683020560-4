-- เลือกชื่อพนักงาน ปี และยอดขายรวม
select
    -- รวมชื่อและนามสกุลเป็นชื่อพนักงาน
    trim(concat(e.first_name, ' ', e.last_name)) as employee,
    -- ปีที่เกิดยอดขาย
    d.year,
    -- รวมยอดขายสุทธิ แล้วปัดเศษให้เหลือ 2 ตำแหน่ง
    round(sum(f.net_amount), 2) as revenue
-- เริ่มจากรายการยอดขาย
from main_warehouse.fact_sales f
-- จับคู่ยอดขายกับชื่อพนักงานด้วยรหัสพนักงาน
join main_warehouse.dim_employee e using (employee_key)
-- จับคู่วันที่ขายเพื่อดูปี
join main_warehouse.dim_date d on d.date_key = f.order_date_key
-- รวมยอดขายแยกตามพนักงานและปี
group by e.employee_id, e.first_name, e.last_name, d.year
-- เรียงตามชื่อพนักงาน แล้วตามปี
order by employee, year