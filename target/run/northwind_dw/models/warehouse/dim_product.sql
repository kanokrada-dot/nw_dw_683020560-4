
    

    create  table
      "northwind_dw"."main_warehouse"."dim_product__dbt_tmp"
  
    
    as (
      with product as (
    select *
    from "northwind_dw"."main_staging"."stg_products"
),

suppliers as (
    select *
    from "northwind_dw"."main_staging"."stg_suppliers"
)

select
    row_number() over (order by p.product_id) as product_key,
    p.product_id,
    p.product_code,
    p.product_name,
    p.description,
    p.supplier_id,
    coalesce(s.supplier_company, 'N/A') as supplier_company,
    p.standard_cost,
    p.list_price,
    p.reorder_level,
    p.target_level,
    p.quantity_per_unit,
    p.discontinued,
    p.minimum_reorder_quantity,
    p.category,
    p.attachments,
    current_timestamp as insertion_timestamp
from product as p
left join suppliers as s
    on s.supplier_id = p.supplier_id
    );
    
  