create database sales_dwh;
go

use sales_dwh;
go

create table dbo.dimcustomer (
    customerkey int identity(1,1) primary key,
    customer_id int not null,
    full_name nvarchar(150) not null,
    gender nvarchar(10),
    email nvarchar(100),
    yearly_income decimal(18,2),
    city nvarchar(100),
    country nvarchar(100),
    load_date datetime default getdate()
);

create table dbo.dimproduct (
    productkey int identity(1,1) primary key,
    product_id int not null,
    product_name nvarchar(150) not null,
    category_name nvarchar(100),
    subcategory_name nvarchar(100),
    standard_cost decimal(18,2),
    list_price decimal(18,2),
    color nvarchar(30),
    load_date datetime default getdate()
);

create table dbo.dimsalesman (
    salesmankey int identity(1,1) primary key,
    salesman_id int not null,
    full_name nvarchar(150) not null,
    job_title nvarchar(100),
    territory_name nvarchar(100),
    sales_quota decimal(18,2),
    load_date datetime default getdate()
);

create table dbo.factsales (
    saleskey bigint identity(1,1) primary key,
    order_number nvarchar(50) not null,
    order_date date not null,
    customerkey int not null foreign key references dbo.dimcustomer(customerkey),
    productkey int not null foreign key references dbo.dimproduct(productkey),
    salesmankey int not null foreign key references dbo.dimsalesman(salesmankey),
    order_quantity int not null,
    unit_price decimal(18,2) not null,
    discount_amount decimal(18,2) default 0,
    product_cost decimal(18,2) not null,
    sales_amount decimal(18,2) not null,
    profit_amount as (sales_amount - product_cost) persisted
);
go
