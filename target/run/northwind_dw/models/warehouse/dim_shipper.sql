
    

    create  table
      "northwind_dw"."warehouse"."dim_shipper__dbt_tmp"
  
    
    as (
      with shippers as (
    select
        cast(shipper_id as integer) as shipper_id,
        shipper_company
    from "northwind_dw"."main_staging"."stg_shippers"
),

unknown_shipper as (
    select
        0 as shipper_key,
        0 as shipper_id,
        'Unknown' as shipper_company,
        current_timestamp as insertion_timestamp
),

known_shippers as (
    select
        shipper_id as shipper_key,
        shipper_id,
        shipper_company,
        current_timestamp as insertion_timestamp
    from shippers
)

select * from unknown_shipper
union all
select * from known_shippers
    );
    
  