-- Phase 1 Data Mart schema for Mini ERP (Postgres)
-- Core: dim_date, dim_store, dim_product, dim_customer, fact_sales

CREATE SCHEMA IF NOT EXISTS dm;

-- Dimension: Date
CREATE TABLE IF NOT EXISTS dm.dim_date (
    date_key      INTEGER PRIMARY KEY,            -- YYYYMMDD
    date_value    DATE    NOT NULL,
    year          SMALLINT NOT NULL,
    quarter       SMALLINT NOT NULL,
    month         SMALLINT NOT NULL,
    day           SMALLINT NOT NULL,
    week          SMALLINT NOT NULL,
    day_of_week   SMALLINT NOT NULL,             -- 1=Mon .. 7=Sun
    is_weekend    BOOLEAN  NOT NULL,
    is_month_end  BOOLEAN  NOT NULL,
    created_at    TIMESTAMP DEFAULT NOW()
);

-- Dimension: Store
CREATE TABLE IF NOT EXISTS dm.dim_store (
    store_key     SERIAL PRIMARY KEY,
    store_code    VARCHAR(50) UNIQUE NOT NULL,
    store_name    VARCHAR(255) NOT NULL,
    city          VARCHAR(100),
    district      VARCHAR(100),
    store_type    VARCHAR(50),                   -- key store / standard / small
    is_active     BOOLEAN DEFAULT TRUE,
    opened_date   DATE,
    closed_date   DATE,
    created_at    TIMESTAMP DEFAULT NOW()
);

-- Dimension: Product (SKU)
CREATE TABLE IF NOT EXISTS dm.dim_product (
    product_key   SERIAL PRIMARY KEY,
    product_code  VARCHAR(50) UNIQUE NOT NULL,
    product_name  VARCHAR(255) NOT NULL,
    brand         VARCHAR(100),
    category      VARCHAR(100),
    sub_category  VARCHAR(100),
    abc_class     CHAR(1),                       -- A/B/C
    xyz_class     CHAR(1),                       -- X/Y/Z
    is_key_sku    BOOLEAN DEFAULT FALSE,
    is_active     BOOLEAN DEFAULT TRUE,
    created_at    TIMESTAMP DEFAULT NOW()
);

-- Dimension: Customer (optional in Phase 1 but sẵn sàng cho sau này)
CREATE TABLE IF NOT EXISTS dm.dim_customer (
    customer_key    SERIAL PRIMARY KEY,
    customer_code   VARCHAR(50) UNIQUE,
    customer_name   VARCHAR(255),
    phone           VARCHAR(20),
    customer_group  VARCHAR(50),                 -- new/loyal/VIP...
    source          VARCHAR(50),                 -- offline/online...
    created_at      TIMESTAMP DEFAULT NOW()
);

-- Fact: Sales (order line grain)
CREATE TABLE IF NOT EXISTS dm.fact_sales (
    sales_id        BIGSERIAL PRIMARY KEY,
    order_id        INTEGER,                     -- reference to OLTP orders.id (for traceability)
    order_line_no   INTEGER,

    date_key        INTEGER NOT NULL REFERENCES dm.dim_date(date_key),
    store_key       INTEGER NOT NULL REFERENCES dm.dim_store(store_key),
    product_key     INTEGER NOT NULL REFERENCES dm.dim_product(product_key),
    customer_key    INTEGER REFERENCES dm.dim_customer(customer_key),

    quantity        NUMERIC(12,2) NOT NULL,
    unit_price      NUMERIC(15,2) NOT NULL,
    discount_amount NUMERIC(15,2) DEFAULT 0,
    net_sales       NUMERIC(15,2) NOT NULL,      -- after discount, before VAT (tuỳ cách định nghĩa)
    cogs            NUMERIC(15,2),               -- cost of goods sold
    gross_profit    NUMERIC(15,2),               -- net_sales - cogs

    channel         VARCHAR(50),                 -- offline/online/fb...
    created_at      TIMESTAMP DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_fact_sales_date_store
    ON dm.fact_sales(date_key, store_key);

CREATE INDEX IF NOT EXISTS idx_fact_sales_product
    ON dm.fact_sales(product_key);
