use sales_dwh;
go

create table dbo.dimcustomer (
    customerkey int identity(1,1) primary key,
    customer_id int not null,
    full_name nvarchar(200) null,
    gender nvarchar(10) null,
    email nvarchar(100) null,
    yearly_income decimal(18,2) null,
    city nvarchar(100) null,
    country nvarchar(100) null,
    load_date datetime null
);

create table dbo.dimproduct (
    productkey int identity(1,1) primary key,
    product_id int not null,
    product_name nvarchar(200) not null,
    category_name nvarchar(100) null,
    subcategory_name nvarchar(100) null,
    standard_cost decimal(18,2) null,
    list_price decimal(18,2) null,
    color nvarchar(50) null,
    load_date datetime null
);

create table dbo.dimsalesman (
    salesmankey int identity(1,1) primary key,
    salesman_id int not null,
    full_name nvarchar(200) null,
    job_title nvarchar(100) null,
    territory_name nvarchar(100) null,
    sales_quota decimal(18,2) null,
    load_date datetime null
);

create table dbo.factsales (
    saleskey int identity(1,1) primary key,
    order_number nvarchar(50) not null,
    order_date date not null,
    customerkey int not null,
    productkey int not null,
    salesmankey int not null,
    order_quantity int not null,
    unit_price decimal(18,2) not null,
    discount_amount decimal(18,2) null,
    product_cost decimal(18,2) not null,
    sales_amount decimal(18,2) not null,
    profit_amount decimal(18,2) null,
    constraint fk_factsales_dimcustomer foreign key (customerkey)
        references dbo.dimcustomer (customerkey),
    constraint fk_factsales_dimproduct foreign key (productkey)
        references dbo.dimproduct (productkey),
    constraint fk_factsales_dimsalesman foreign key (salesmankey)
        references dbo.dimsalesman (salesmankey)
);

create table dbo.meta_control_table (
    source_table nvarchar(100) primary key,
    last_load_date datetime null
);
