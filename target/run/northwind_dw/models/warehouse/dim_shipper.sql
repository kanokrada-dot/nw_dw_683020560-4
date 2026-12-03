
    

    create  table
      "northwind_dw"."warehouse"."dim_shipper__dbt_tmp"
  
    
    as (
      select
row_number() over (order by shipper_id) as shipper_key, -- surrogate key
    shipper_id, -- natural key
    shipper_company,
    current_timestamp as insertion_timestamp
from "northwind_dw"."main_staging"."stg_shippers"
union all
select
    0 as shipper_key,
    null as shipper_id,
    'Unknow' as shipper_company,
    current_timestamp as insertion_timestamp
-- เติมคอลัมน์ที่เหลือให้ครบจํา นวนและเรียงลํา ดับเดียวกับ select ด้านบน
from "northwind_dw"."main_staging"."stg_shippers"
    );
    
  