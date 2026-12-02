
  
  create view "northwind_dw"."main"."stg_products__dbt_tmp" as (
    select
supplier_ids,                                  
id,                                
product_code,                                    
product_name,                                
description,                                
standard_cost,                                  
list_price,                                  
reorder_level,                                   
target_level,                                   
quantity_per_unit,                               
discontinued,                                   
minimum_reorder_quantity,                        
category,                                        
attachments
from"northwind_dw"."raw"."products"
  );
