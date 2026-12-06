use sales_dwh;
go
select 'dimcustomer' as table_name, count(*) as row_count from dbo.dimcustomer
union all
select 'dimproduct', count(*) from dbo.dimproduct
union all
select 'dimsalesman', count(*) from dbo.dimsalesman
union all
select 'factsales', count(*) from dbo.factsales
union all
select 'meta_control_table', count(*) from dbo.meta_control_table;

select
    source_table,
    last_load_date
from dbo.meta_control_table
order by source_table;

select
    count(*) as total_rows,
    sum(case when order_number is null or ltrim(rtrim(order_number)) = '' then 1 else 0 end) as null_order_number,
    sum(case when order_date is null then 1 else 0 end) as null_order_date,
    sum(case when customerkey is null then 1 else 0 end) as null_customerkey,
    sum(case when productkey is null then 1 else 0 end) as null_productkey,
    sum(case when salesmankey is null then 1 else 0 end) as null_salesmankey,
    sum(case when order_quantity is null then 1 else 0 end) as null_order_quantity,
    sum(case when unit_price is null then 1 else 0 end) as null_unit_price,
    sum(case when product_cost is null then 1 else 0 end) as null_product_cost,
    sum(case when sales_amount is null then 1 else 0 end) as null_sales_amount
from dbo.factsales;

select count(*) as orphan_customer_rows
from dbo.factsales f
left join dbo.dimcustomer c
    on f.customerkey = c.customerkey
where c.customerkey is null;

select count(*) as orphan_product_rows
from dbo.factsales f
left join dbo.dimproduct p
    on f.productkey = p.productkey
where p.productkey is null;

select count(*) as orphan_salesman_rows
from dbo.factsales f
left join dbo.dimsalesman s
    on f.salesmankey = s.salesmankey
where s.salesmankey is null;

select
    order_number,
    productkey,
    customerkey,
    salesmankey,
    count(*) as duplicate_count
from dbo.factsales
group by
    order_number,
    productkey,
    customerkey,
    salesmankey
having count(*) > 1;

select
    min(order_date) as min_order_date,
    max(order_date) as max_order_date,
    sum(order_quantity) as total_quantity,
    sum(sales_amount) as total_sales_amount,
    sum(product_cost) as total_product_cost,
    sum(profit_amount) as total_profit_amount
from dbo.factsales;

select top (20)
    f.saleskey,
    f.order_number,
    f.order_date,
    c.full_name as customer_name,
    p.product_name,
    s.full_name as salesman_name,
    f.order_quantity,
    f.unit_price,
    f.discount_amount,
    f.product_cost,
    f.sales_amount,
    f.profit_amount
from dbo.factsales f
inner join dbo.dimcustomer c
    on f.customerkey = c.customerkey
inner join dbo.dimproduct p
    on f.productkey = p.productkey
inner join dbo.dimsalesman s
    on f.salesmankey = s.salesmankey
order by f.saleskey desc;
