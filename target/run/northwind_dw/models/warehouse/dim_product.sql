
    

    create  table
      "northwind_dw"."warehouse"."dim_product__dbt_tmp"
  
    
    as (
      WITH product as{
    select * from"northwind_dw"."main_staging"."stg_products"
}
suppliers as {
     select * from"northwind_dw"."main_staging"."stg_suppliers"
}

select
    p.product_id,
    p.product_code,
    p.product_name,
    p.description,
    coalesce(s.supplier_company, 'N/A') as suppiler_company
    p.standard_cost,
    p.list_price,
    p.reorder_level,
    p.target_level,
    p.quantity_per_unit,
    p.discontinued,
    p.minimum_reorder_quantity,
    p.category,
    p.attachments
    current_timestamp as insertion_timestamp
from products p
left join suppliers s on s.suppliers=p.products
    );
    
  