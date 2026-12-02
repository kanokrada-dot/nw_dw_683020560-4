
  
  create view "northwind_dw"."main_staging"."stg_products__dbt_tmp" as (
    select
    id as product_id,
    product_code,
    product_name,
    description,
    cast(split_part(supplier_ids, ';', 1) as integer) as supplier_id,
    standard_cost,
    list_price,
    reorder_level,
    target_level,
    quantity_per_unit,
    --cast คือเปลี่ยยนชนิดtype
    cast(discontinued as boolean) as discontinued,
    minimum_reorder_quantity,
    --ค่าสินค้าที่เพี้ยนจากไฟล์ต้นทาง แก้กลับเป็นDairy products
    replace(category, '`dl_northwind`.`products`','Dairy products') as category,
    attachments
from "northwind_dw"."raw"."products"
  );
