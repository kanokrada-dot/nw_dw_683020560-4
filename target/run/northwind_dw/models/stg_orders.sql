
  
  create view "northwind_dw"."main"."stg_orders__dbt_tmp" as (
    select
    id,                                              
    employee_id,                                
    customer_id,                               
    order_date,                              
    shipped_date,                              
    shipper_id,                                
    ship_name,                                
    ship_address,                      
    ship_city,                            
    ship_state_province,                          
    ship_zip_postal_code,                      
    ship_country_region,                       
    shipping_fee,                            
    taxes,                                     
    payment_type,                            
    paid_date,                                
    notes,                                  
    tax_rate,                                  
    tax_status_id,                   
    status_id
from"northwind_dw"."raw"."orders"
  );
