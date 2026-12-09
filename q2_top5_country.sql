-- เลือกข้อมูลที่จะให้แสดงในผลลัพธ์
select
    -- ชื่อบริษัทลูกค้าและเมืองที่ตั้ง
    d.company,
    d.city,
    -- นับจำนวนคำสั่งซื้อที่ไม่ซ้ำ โดยแยกระบบขาย current/legacy ด้วย
    count(distinct (f.source_system, f.order_id)) as orders,
    -- รวมยอดขายสุทธิของลูกค้า แล้วปัดเศษให้เหลือ 2 ตำแหน่ง
    round(sum(f.net_amount), 2) as revenue
-- เริ่มจากตารางยอดขาย
from main_warehouse.fact_sales f
-- จับคู่ยอดขายกับข้อมูลบริษัทและเมืองด้วยรหัสลูกค้า
join main_warehouse.dim_customer d using (customer_key)
-- รวมยอดแยกตามลูกค้าและเมือง
group by d.customer_id, d.company, d.city
-- เรียงจากยอดขายสูงสุดไปต่ำสุด แล้วแสดง 5 อันดับแรก
order by revenue desc
limit 5
