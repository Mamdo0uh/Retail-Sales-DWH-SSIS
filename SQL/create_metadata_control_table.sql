CREATE TABLE dbo.meta_control_table (
    source_table VARCHAR(100) PRIMARY KEY,
    last_load_date DATETIME NULL
);

INSERT INTO dbo.meta_control_table (source_table, last_load_date)
VALUES ('sales order headers', '1900-01-01');
