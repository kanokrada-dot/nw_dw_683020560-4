
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  select source_system, order_id, product_key, count(*) as n
from "northwind_dw"."main_warehouse"."fact_sales"
group by 1, 2, 3
having count(*) > 1
  
  
      
    ) dbt_internal_test