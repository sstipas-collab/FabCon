/*
You should have already deployed 3 warehouses:
1. wh_bronze
2. wh_silver
3. wh_gold
*/

USE wh_bronze
GO

DROP TABLE IF EXISTS dbo.application_cities
DROP TABLE IF EXISTS dbo.application_countries
DROP TABLE IF EXISTS dbo.application_state_provinces
DROP TABLE IF EXISTS dbo.sales_invoices
DROP TABLE IF EXISTS dbo.sales_invoice_lines


CREATE TABLE dbo.application_cities (
    city_id                         INT             NULL,
    city_name                       VARCHAR(8000)   NULL,
    state_province_id               INT             NULL,
    location                        VARCHAR(8000)   NULL,
    latest_recorded_population      BIGINT          NULL,
    load_datetime                   DATETIME2(6)    NULL
)


CREATE TABLE dbo.application_countries (
    country_id                      INT             NULL,
    country_name                    VARCHAR(8000)   NULL,
    formal_name                     VARCHAR(8000)   NULL,
    iso_alpha_3_code                VARCHAR(8000)   NULL,
    iso_numeric_code                INT             NULL,
    country_type                    VARCHAR(8000)   NULL,
    latest_recorded_population      BIGINT          NULL,
    continent                       VARCHAR(8000)   NULL,
    region                          VARCHAR(8000)   NULL,
    subregion                       VARCHAR(8000)   NULL,
    load_datetime                   DATETIME2(6)    NULL
)


CREATE TABLE dbo.application_state_provinces (
    state_province_id               INT             NULL,
    state_province_code             VARCHAR(8000)   NULL,
    state_province_name             VARCHAR(8000)   NULL,
    country_id                      INT             NULL,
    sales_territory                 VARCHAR(8000)   NULL,
    latest_recorded_population      BIGINT          NULL,
    load_datetime                   DATETIME2(6)    NULL
)


CREATE TABLE dbo.sales_invoices (
    invoice_id                      INT             NULL,
    customer_id                     INT             NULL,
    delivery_city_id                INT             NULL,
    bill_to_customer_id             INT             NULL,
    order_id                        INT             NULL,
    delivery_method_id              INT             NULL,
    contact_person_id               INT             NULL,
    accounts_person_id              INT             NULL,
    salesperson_person_id           INT             NULL,
    packed_by_person_id             INT             NULL,
    invoice_date                    DATE            NULL,
    customer_purchase_order_number  VARCHAR(8000)   NULL,
    is_credit_note                  BIT             NULL,
    credit_note_reason              VARCHAR(8000)   NULL,
    comments                        VARCHAR(8000)   NULL,
    delivery_instructions           VARCHAR(8000)   NULL,
    internal_comments               VARCHAR(8000)   NULL,
    total_dry_items                 INT             NULL,
    total_chiller_items             INT             NULL,
    delivery_run                    VARCHAR(8000)   NULL,
    run_position                    VARCHAR(8000)   NULL,
    returned_delivery_data          VARCHAR(8000)   NULL,
    confirmed_delivery_time         DATETIME2(6)    NULL,
    confirmed_received_by           VARCHAR(8000)   NULL,
    load_datetime                   DATETIME2(6)    NULL
)


CREATE TABLE dbo.sales_invoice_lines (
    invoice_line_id                 INT             NULL,
    invoice_id                      INT             NULL,
    stock_item_id                   INT             NULL,
    description                     VARCHAR(8000)   NULL,
    package_type_id                 INT             NULL,
    quantity                        INT             NULL,
    unit_price                      DECIMAL(18, 2)  NULL,
    tax_rate                        DECIMAL(18, 3)  NULL,
    tax_amount                      DECIMAL(18, 2)  NULL,
    line_profit                     DECIMAL(18, 2)  NULL,
    extended_price                  DECIMAL(18, 2)  NULL,
    load_datetime                   DATETIME2(6)    NULL
)


-- Preload the following tables either from a lakehouse, by using a COPY INTO or OPENROWSET command, or a pipeline.
-- The following code is provided as a guide for which tables to load.
-- Data is provided on the share for all these tables. 
/*
INSERT dbo.application_cities
SELECT
    city_id,
    city_name,
    state_province_id,
    location,
    latest_recorded_population,
    load_datetime
FROM lh_lab_data.dbo.application_cities


INSERT INTO dbo.application_countries
SELECT
    country_id,
    country_name,
    formal_name,
    iso_alpha_3_code,
    iso_numeric_code,
    country_type,
    latest_recorded_population,
    continent,
    region,
    subregion,
    load_datetime
FROM lh_lab_data.dbo.application_countries


INSERT INTO dbo.sales_invoices
SELECT
    invoice_id,
    customer_id,
    delivery_city_id,
    bill_to_customer_id,
    order_id,
    delivery_method_id,
    contact_person_id,
    accounts_person_id,
    salesperson_person_id,
    packed_by_person_id,
    invoice_date,
    customer_purchase_order_number,
    is_credit_note,
    credit_note_reason,
    comments,
    delivery_instructions,
    internal_comments,
    total_dry_items,
    total_chiller_items,
    delivery_run,
    run_position,
    returned_delivery_data,
    confirmed_delivery_time,
    confirmed_received_by,
    load_datetime
FROM lh_lab_data.dbo.sales_invoices*/
GO

USE wh_silver
GO

DROP TABLE IF EXISTS dbo.city
DROP TABLE IF EXISTS dbo.country
DROP TABLE IF EXISTS dbo.state_province
DROP TABLE IF EXISTS dbo.invoice
DROP TABLE IF EXISTS dbo.invoice_line_item


CREATE TABLE dbo.city (
    city_id                         INT             NULL,
    city                            VARCHAR(200)    NULL,
    state_province_id               INT             NULL,
    latest_recorded_population      BIGINT          NULL,
    bronze_load_datetime            DATETIME2(6)    NULL,
    silver_load_datetime            DATETIME2(6)    NULL
)


CREATE TABLE dbo.country (
    country_id                      INT             NULL,
    country                         VARCHAR(240)    NULL,
    formal_name                     VARCHAR(240)    NULL,
    iso_alpha_3_code                VARCHAR(12)     NULL,
    iso_numeric_code                INT             NULL,
    country_type                    VARCHAR(80)     NULL,
    latest_recorded_population      BIGINT          NULL,
    continent                       VARCHAR(120)    NULL,
    region                          VARCHAR(120)    NULL,
    subregion                       VARCHAR(120)    NULL,
    bronze_load_datetime            DATETIME2(6)    NULL,
    silver_load_datetime            DATETIME2(6)    NULL
)


CREATE TABLE dbo.state_province (
    state_province_id               INT             NULL,
    state_province_code             VARCHAR(20)     NULL,
    state_province                  VARCHAR(200)    NULL,
    country_id                      INT             NULL,
    sales_territory                 VARCHAR(200)    NULL,
    latest_recorded_population      BIGINT          NULL,
    bronze_load_datetime            DATETIME2(6)    NULL,
    silver_load_datetime            DATETIME2(6)    NULL
)


CREATE TABLE dbo.invoice (
    invoice_id                      INT             NULL,
    customer_id                     INT             NULL,
    delivery_city_id                INT             NULL,
    bill_to_customer_id             INT             NULL,
    order_id                        INT             NULL,
    delivery_method_id              INT             NULL,
    contact_person_id               INT             NULL,
    accounts_person_id              INT             NULL,
    salesperson_person_id           INT             NULL,
    packed_by_person_id             INT             NULL,
    invoice_date                    DATE            NULL,
    customer_purchase_order_number  VARCHAR(80)     NULL,
    is_credit_note                  BIT             NULL,
    credit_note_reason              VARCHAR(8000)   NULL,
    comments                        VARCHAR(8000)   NULL,
    delivery_instructions           VARCHAR(8000)   NULL,
    internal_comments               VARCHAR(8000)   NULL,
    total_dry_items                 INT             NULL,
    total_chiller_items             INT             NULL,
    delivery_run                    VARCHAR(20)     NULL,
    run_position                    VARCHAR(20)     NULL,
    returned_delivery_data          VARCHAR(8000)   NULL,
    confirmed_delivery_time         DATETIME2(6)    NULL,
    confirmed_received_by           VARCHAR(8000)   NULL,
    bronze_load_datetime            DATETIME2(6)    NULL,
    silver_load_datetime            DATETIME2(6)    NULL
)


CREATE TABLE dbo.invoice_line_item (
    invoice_line_id                 INT             NULL,
    invoice_id                      INT             NULL,
    stock_item_id                   INT             NULL,
    [description]                   VARCHAR(400)    NULL,
    package_type_id                 INT             NULL,
    quantity                        INT             NULL,
    unit_price                      DECIMAL(18, 2)  NULL,
    tax_rate                        DECIMAL(18, 3)  NULL,
    tax_amount                      DECIMAL(18, 2)  NULL,
    line_profit                     DECIMAL(18, 2)  NULL,
    extended_price                  DECIMAL(18, 2)  NULL,
    total_excluding_tax             DECIMAL(18, 2)  NULL,
    bronze_load_datetime            DATETIME2(6)    NULL,
    silver_load_datetime            DATETIME2(6)    NULL
)
GO

USE wh_gold
GO

DROP TABLE IF EXISTS dbo.dim_city
DROP TABLE IF EXISTS dbo.dim_customer
DROP TABLE IF EXISTS dbo.dim_date
DROP TABLE IF EXISTS dbo.dim_employee
DROP TABLE IF EXISTS dbo.dim_stock_item
DROP TABLE IF EXISTS dbo.fact_sale
DROP TABLE IF EXISTS dbo.fact_sale_big
DROP TABLE IF EXISTS dbo.fact_sale_big_clustered


CREATE TABLE dbo.dim_city (
    city_key                      INT               NOT NULL,
    wwi_city_id                   INT               NOT NULL,
    city                          VARCHAR(50)       NOT NULL,
    state_province                VARCHAR(50)       NOT NULL,
    country                       VARCHAR(60)       NOT NULL,
    continent                     VARCHAR(30)       NOT NULL,
    region                        VARCHAR(30)       NOT NULL,
    subregion                     VARCHAR(30)       NOT NULL,
    sales_territory               VARCHAR(50)       NOT NULL,
    latest_recorded_population    BIGINT            NULL,
    record_start_date             DATE              NOT NULL,
    record_end_date               DATE              NOT NULL
)


CREATE TABLE dbo.dim_customer (
    customer_key                  INT               NOT NULL,
    wwi_customer_id               INT               NOT NULL,
    customer                      VARCHAR(100)      NOT NULL,
    bill_to_customer              VARCHAR(100)      NOT NULL,
    category                      VARCHAR(50)       NOT NULL,
    buying_group                  VARCHAR(50)       NOT NULL,
    primary_contact               VARCHAR(50)       NOT NULL,
    postal_code                   VARCHAR(10)       NOT NULL
)


CREATE TABLE dbo.dim_date (
    date                          DATE              NOT NULL,
    day_number                    INT               NOT NULL,
    day                           VARCHAR(10)       NOT NULL,
    month                         VARCHAR(10)       NOT NULL,
    short_month                   VARCHAR(3)        NOT NULL,
    calendar_month_number         INT               NOT NULL,
    calendar_month_label          VARCHAR(20)       NOT NULL,
    calendar_year                 INT               NOT NULL,
    calendar_year_label           VARCHAR(10)       NOT NULL,
    fiscal_month_number           INT               NOT NULL,
    fiscal_month_label            VARCHAR(20)       NOT NULL,
    fiscal_year                   INT               NOT NULL,
    fiscal_year_label             VARCHAR(10)       NOT NULL,
    iso_week_number               INT               NOT NULL
) 


CREATE TABLE dbo.dim_employee (
    employee_key                  INT               NOT NULL,
    wwi_employee_id               INT               NOT NULL,
    employee                      VARCHAR(50)       NOT NULL,
    preferred_name                VARCHAR(50)       NOT NULL,
    is_salesperson                BIT               NOT NULL
) 


CREATE TABLE dbo.dim_stock_item (
    stock_item_key                INT               NOT NULL,
    wwi_stock_item_id             INT               NOT NULL,
    stock_item                    VARCHAR(100)      NOT NULL,
    color                         VARCHAR(20)       NOT NULL,
    selling_package               VARCHAR(50)       NOT NULL,
    buying_package                VARCHAR(50)       NOT NULL,
    brand                         VARCHAR(50)       NOT NULL,
    size                          VARCHAR(20)       NOT NULL,
    lead_time_days                INT               NOT NULL,
    quantity_per_outer            INT               NOT NULL,
    is_chiller_stock              BIT               NOT NULL,
    barcode                       VARCHAR(50)       NULL,
    tax_rate                      DECIMAL(18, 3)    NOT NULL,
    unit_price                    DECIMAL(18, 2)    NOT NULL,
    recommended_retail_price      DECIMAL(18, 2)    NULL,
    typical_weight_per_unit       DECIMAL(18, 3)    NOT NULL
)


CREATE TABLE dbo.fact_sale (
    sale_key                      BIGINT IDENTITY   NOT NULL,
    wwi_invoice_id                INT               NOT NULL,
    invoice_date_key              DATE              NOT NULL,
    delivery_date_key             DATE              NULL,
    city_key                      INT               NOT NULL,
    customer_key                  INT               NOT NULL,
    bill_to_customer_key          INT               NOT NULL,
    stock_item_key                INT               NOT NULL,
    salesperson_key               INT               NOT NULL,
    description                   VARCHAR(100)      NOT NULL,
    quantity                      INT               NOT NULL,
    unit_price                    DECIMAL(18, 2)    NOT NULL,
    tax_rate                      DECIMAL(18, 3)    NOT NULL,
    total_excluding_tax           DECIMAL(18, 2)    NOT NULL,
    tax_amount                    DECIMAL(18, 2)    NOT NULL,
    profit                        DECIMAL(18, 2)    NOT NULL,
    total_including_tax           DECIMAL(18, 2)    NOT NULL,
    total_dry_items               INT               NOT NULL,
    total_chiller_items           INT               NOT NULL
)


CREATE TABLE dbo.fact_sale_big (
    sale_key                      BIGINT            NOT NULL,
    wwi_invoice_id                INT               NOT NULL,
    invoice_date_key              DATE              NOT NULL,
    delivery_date_key             DATE              NULL,
    city_key                      INT               NOT NULL,
    customer_key                  INT               NOT NULL,
    bill_to_customer_key          INT               NOT NULL,
    stock_item_key                INT               NOT NULL,
    salesperson_key               INT               NOT NULL,
    description                   VARCHAR(100)      NOT NULL,
    quantity                      INT               NOT NULL,
    unit_price                    DECIMAL(18, 2)    NOT NULL,
    tax_rate                      DECIMAL(18, 3)    NOT NULL,
    total_excluding_tax           DECIMAL(18, 2)    NOT NULL,
    tax_amount                    DECIMAL(18, 2)    NOT NULL,
    profit                        DECIMAL(18, 2)    NOT NULL,
    total_including_tax           DECIMAL(18, 2)    NOT NULL,
    total_dry_items               INT               NOT NULL,
    total_chiller_items           INT               NOT NULL
)


CREATE TABLE dbo.fact_sale_big_clustered (
    sale_key                      BIGINT            NOT NULL,
    wwi_invoice_id                INT               NOT NULL,
    invoice_date_key              DATE              NOT NULL,
    delivery_date_key             DATE              NULL,
    city_key                      INT               NOT NULL,
    customer_key                  INT               NOT NULL,
    bill_to_customer_key          INT               NOT NULL,
    stock_item_key                INT               NOT NULL,
    salesperson_key               INT               NOT NULL,
    description                   VARCHAR(100)      NOT NULL,
    quantity                      INT               NOT NULL,
    unit_price                    DECIMAL(18, 2)    NOT NULL,
    tax_rate                      DECIMAL(18, 3)    NOT NULL,
    total_excluding_tax           DECIMAL(18, 2)    NOT NULL,
    tax_amount                    DECIMAL(18, 2)    NOT NULL,
    profit                        DECIMAL(18, 2)    NOT NULL,
    total_including_tax           DECIMAL(18, 2)    NOT NULL,
    total_dry_items               INT               NOT NULL,
    total_chiller_items           INT               NOT NULL
)
WITH (CLUSTER BY (invoice_date_key))

-- Preload the following tables either from a lakehouse, by using a COPY INTO or OPENROWSET command, or a pipeline.
-- The following code is provided as a guide for which tables to load.
-- Data is provided on the share for all these tables except fact_sale_big and fact_sale_big_clustered. For a video example of clustering visit: https://www.youtube.com/watch?v=WG5DSKuFyqw 
/*
INSERT INTO dbo.dim_customer
SELECT
    customer_key,
    wwi_customer_id,
    customer,
    bill_to_customer,
    category,
    buying_group,
    primary_contact,
    postal_code
FROM lh_lab_data.dbo.dim_customer;


INSERT INTO dbo.dim_date
SELECT 
    date,
    day_number,
    day,
    month,
    short_month,
    calendar_month_number,
    calendar_month_label,
    calendar_year,
    calendar_year_label,
    fiscal_month_number,
    fiscal_month_label,
    fiscal_year,
    fiscal_year_label,
    iso_week_number
FROM lh_lab_data.dbo.dim_date;


INSERT INTO dbo.dim_employee
SELECT
    employee_key,
    wwi_employee_id,
    employee,
    preferred_name,
    is_salesperson
FROM lh_lab_data.dbo.dim_employee;


INSERT INTO dbo.dim_stock_item
SELECT
    stock_item_key,
    wwi_stock_item_id,
    stock_item,
    color,
    selling_package,
    buying_package,
    brand,
    size,
    lead_time_days,
    quantity_per_outer,
    is_chiller_stock,
    barcode,
    tax_rate,
    unit_price,
    recommended_retail_price,
    typical_weight_per_unit 
FROM lh_lab_data.dbo.dim_stock_item;


INSERT INTO dbo.fact_sale_big
SELECT
    sale_key,
    wwi_invoice_id,
    invoice_date_key,
    delivery_date_key,
    city_key,
    customer_key,
    bill_to_customer_key,
    stock_item_key,
    salesperson_key,
    description,
    quantity,
    unit_price,
    tax_rate,
    total_excluding_tax,
    tax_amount,
    profit,
    total_including_tax,
    total_dry_items,
    total_chiller_items
FROM lh_lab_data.dbo.fact_sale_big;


INSERT INTO dbo.fact_sale_big_clustered
SELECT
    sale_key,
    wwi_invoice_id,
    invoice_date_key,
    delivery_date_key,
    city_key,
    customer_key,
    bill_to_customer_key,
    stock_item_key,
    salesperson_key,
    description,
    quantity,
    unit_price,
    tax_rate,
    total_excluding_tax,
    tax_amount,
    profit,
    total_including_tax,
    total_dry_items,
    total_chiller_items
FROM lh_lab_data.dbo.fact_sale_big;
*/
GO