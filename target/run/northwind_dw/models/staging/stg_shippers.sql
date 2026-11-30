
  
  create view "northwind_dw"."main_staging"."stg_shippers__dbt_tmp" as (
    select
    id         as shipper_id,                 
    company    as shipper_company                             
from "northwind_dw"."raw"."shippers"
  );
