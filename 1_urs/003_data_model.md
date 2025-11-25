# 003 - Data Model: OIDD_Rec1

## 1. Database Schema Overview

### Entity Relationship Diagram

```
┌─────────────┐       ┌──────────────┐       ┌─────────────┐
│  Customers  │───────│    Orders    │───────│   Branches  │
└─────────────┘       └──────────────┘       └─────────────┘
                             │
                             │
                      ┌──────────────┐
                      │ Order Items  │
                      └──────────────┘
                             │
                             │
┌─────────────┐       ┌──────────────┐       ┌─────────────┐
│  Products   │───────│  Inventory   │───────│  Suppliers  │
└─────────────┘       └──────────────┘       └─────────────┘
       │
       │
┌─────────────┐
│ Categories  │
└─────────────┘
```

---

## 2. Core Tables

### 2.1 Products Table

```sql
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES categories(id),
    supplier_id INTEGER REFERENCES suppliers(id),
    
    -- Pricing
    unit_price DECIMAL(15,2) NOT NULL,
    cost_price DECIMAL(15,2),
    
    -- Attributes
    unit VARCHAR(50),
    barcode VARCHAR(100),
    description TEXT,
    
    -- Status
    is_active BOOLEAN DEFAULT true,
    
    -- Timestamps
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_products_code ON products(code);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_name ON products USING gin(name gin_trgm_ops);
```

### 2.2 Customers Table

```sql
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(255),
    
    -- Address
    address TEXT,
    city VARCHAR(100),
    district VARCHAR(100),
    
    -- Segmentation
    customer_group VARCHAR(50),
    
    -- Purchase History
    first_purchase_date DATE,
    last_purchase_date DATE,
    total_orders INTEGER DEFAULT 0,
    total_spent DECIMAL(15,2) DEFAULT 0,
    
    -- RFM Scores (calculated)
    recency_score INTEGER,
    frequency_score INTEGER,
    monetary_score INTEGER,
    rfm_segment VARCHAR(20),
    
    -- Status
    is_active BOOLEAN DEFAULT true,
    
    -- Timestamps
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_phone ON customers(phone);
CREATE INDEX idx_customers_rfm ON customers(rfm_segment);
CREATE INDEX idx_customers_last_purchase ON customers(last_purchase_date);
```

### 2.3 Orders Table

```sql
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    
    -- Relations
    customer_id INTEGER REFERENCES customers(id),
    branch_id INTEGER REFERENCES branches(id),
    employee_id INTEGER REFERENCES employees(id),
    
    -- Order Info
    order_date TIMESTAMP NOT NULL,
    status VARCHAR(50) DEFAULT 'completed',
    
    -- Amounts
    subtotal DECIMAL(15,2) NOT NULL,
    discount DECIMAL(15,2) DEFAULT 0,
    total_amount DECIMAL(15,2) NOT NULL,
    
    -- Payment
    payment_method VARCHAR(50),
    
    -- Timestamps
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_branch ON orders(branch_id);
CREATE INDEX idx_orders_status ON orders(status);
```

### 2.4 Order Items Table

```sql
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(id),
    
    -- Quantities
    quantity DECIMAL(10,2) NOT NULL,
    unit_price DECIMAL(15,2) NOT NULL,
    discount DECIMAL(15,2) DEFAULT 0,
    subtotal DECIMAL(15,2) NOT NULL,
    
    -- Timestamps
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
```

### 2.5 Inventory Table

```sql
CREATE TABLE inventory (
    id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(id),
    branch_id INTEGER REFERENCES branches(id),
    
    -- Stock Levels
    quantity DECIMAL(10,2) DEFAULT 0,
    reorder_point DECIMAL(10,2),
    reorder_quantity DECIMAL(10,2),
    
    -- Status
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    UNIQUE(product_id, branch_id)
);

CREATE INDEX idx_inventory_product ON inventory(product_id);
CREATE INDEX idx_inventory_branch ON inventory(branch_id);
CREATE INDEX idx_inventory_low_stock ON inventory(quantity) WHERE quantity < reorder_point;
```

### 2.6 Branches Table

```sql
CREATE TABLE branches (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    
    -- Location
    address TEXT,
    city VARCHAR(100),
    phone VARCHAR(20),
    
    -- Management
    manager_id INTEGER REFERENCES employees(id),
    
    -- Status
    is_active BOOLEAN DEFAULT true,
    
    -- Timestamps
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### 2.7 Employees Table

```sql
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(255),
    
    -- Employment
    branch_id INTEGER REFERENCES branches(id),
    position VARCHAR(100),
    hire_date DATE,
    
    -- Status
    is_active BOOLEAN DEFAULT true,
    
    -- Timestamps
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_branch ON employees(branch_id);
```

### 2.8 Categories Table

```sql
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    parent_id INTEGER REFERENCES categories(id),
    
    -- Hierarchy
    level INTEGER DEFAULT 1,
    path VARCHAR(500),
    
    -- Status
    is_active BOOLEAN DEFAULT true,
    
    -- Timestamps
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### 2.9 Suppliers Table

```sql
CREATE TABLE suppliers (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(255),
    address TEXT,
    
    -- Performance Metrics
    on_time_delivery_rate DECIMAL(5,2),
    average_lead_time INTEGER,
    
    -- Status
    is_active BOOLEAN DEFAULT true,
    
    -- Timestamps
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

---

## 3. Analytics Tables

### 3.1 RFM Segments Table

```sql
CREATE TABLE rfm_segments (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    
    -- RFM Scores
    recency_score INTEGER CHECK (recency_score BETWEEN 1 AND 5),
    frequency_score INTEGER CHECK (frequency_score BETWEEN 1 AND 5),
    monetary_score INTEGER CHECK (monetary_score BETWEEN 1 AND 5),
    
    -- Segment
    rfm_segment VARCHAR(20),
    segment_name VARCHAR(100),
    
    -- Metrics
    days_since_last_purchase INTEGER,
    total_orders INTEGER,
    total_spent DECIMAL(15,2),
    
    -- Calculation
    calculated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_rfm_customer ON rfm_segments(customer_id);
CREATE INDEX idx_rfm_segment ON rfm_segments(rfm_segment);
```

### 3.2 Cohort Analysis Table

```sql
CREATE TABLE cohort_analysis (
    id SERIAL PRIMARY KEY,
    cohort_month DATE NOT NULL,
    month_number INTEGER NOT NULL,
    
    -- Metrics
    customers_count INTEGER,
    orders_count INTEGER,
    revenue DECIMAL(15,2),
    retention_rate DECIMAL(5,2),
    
    -- Calculation
    calculated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    UNIQUE(cohort_month, month_number)
);

CREATE INDEX idx_cohort_month ON cohort_analysis(cohort_month);
```

### 3.3 ABC Classification Table

```sql
CREATE TABLE abc_classification (
    id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(id),
    
    -- Metrics
    total_revenue DECIMAL(15,2),
    total_quantity DECIMAL(10,2),
    revenue_contribution DECIMAL(5,2),
    cumulative_percentage DECIMAL(5,2),
    
    -- Classification
    abc_class CHAR(1) CHECK (abc_class IN ('A', 'B', 'C')),
    
    -- Period
    period_start DATE,
    period_end DATE,
    
    -- Calculation
    calculated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_abc_product ON abc_classification(product_id);
CREATE INDEX idx_abc_class ON abc_classification(abc_class);
```

### 3.4 Product Affinity Table

```sql
CREATE TABLE product_affinity (
    id SERIAL PRIMARY KEY,
    product_a_id INTEGER REFERENCES products(id),
    product_b_id INTEGER REFERENCES products(id),
    
    -- Metrics
    support DECIMAL(5,4),
    confidence DECIMAL(5,4),
    lift DECIMAL(5,4),
    
    -- Counts
    transactions_with_both INTEGER,
    transactions_with_a INTEGER,
    total_transactions INTEGER,
    
    -- Calculation
    calculated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    UNIQUE(product_a_id, product_b_id)
);

CREATE INDEX idx_affinity_product_a ON product_affinity(product_a_id);
CREATE INDEX idx_affinity_lift ON product_affinity(lift DESC);
```

### 3.5 KPI Snapshots Table

```sql
CREATE TABLE kpi_snapshots (
    id SERIAL PRIMARY KEY,
    
    -- Dimensions
    snapshot_date DATE NOT NULL,
    kpi_name VARCHAR(100) NOT NULL,
    branch_id INTEGER REFERENCES branches(id),
    category_id INTEGER REFERENCES categories(id),
    
    -- Value
    kpi_value DECIMAL(15,2),
    
    -- Metadata
    unit VARCHAR(50),
    target_value DECIMAL(15,2),
    
    -- Timestamps
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    UNIQUE(snapshot_date, kpi_name, branch_id, category_id)
);

CREATE INDEX idx_kpi_date ON kpi_snapshots(snapshot_date);
CREATE INDEX idx_kpi_name ON kpi_snapshots(kpi_name);
```

---

## 4. Import Tables

### 4.1 Import Logs Table

```sql
CREATE TABLE import_logs (
    id SERIAL PRIMARY KEY,
    
    -- Import Info
    import_type VARCHAR(50) NOT NULL,
    file_name VARCHAR(255),
    file_size INTEGER,
    
    -- Results
    status VARCHAR(50) DEFAULT 'processing',
    records_total INTEGER,
    records_success INTEGER,
    records_failed INTEGER,
    
    -- Errors
    error_details JSONB,
    
    -- Timestamps
    started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP
);

CREATE INDEX idx_import_type ON import_logs(import_type);
CREATE INDEX idx_import_status ON import_logs(status);
```

---

## 5. Materialized Views

### 5.1 Daily Sales Summary

```sql
CREATE MATERIALIZED VIEW mv_daily_sales AS
SELECT 
    DATE(order_date) as date,
    branch_id,
    COUNT(*) as order_count,
    COUNT(DISTINCT customer_id) as customer_count,
    SUM(total_amount) as total_revenue,
    AVG(total_amount) as avg_order_value
FROM orders
WHERE status = 'completed'
GROUP BY DATE(order_date), branch_id;

CREATE UNIQUE INDEX idx_mv_daily_sales ON mv_daily_sales(date, branch_id);
```

### 5.2 Product Performance

```sql
CREATE MATERIALIZED VIEW mv_product_performance AS
SELECT 
    p.id as product_id,
    p.code,
    p.name,
    p.category_id,
    COUNT(DISTINCT oi.order_id) as order_count,
    SUM(oi.quantity) as total_quantity,
    SUM(oi.subtotal) as total_revenue,
    AVG(oi.unit_price) as avg_price
FROM products p
LEFT JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.code, p.name, p.category_id;

CREATE UNIQUE INDEX idx_mv_product_perf ON mv_product_performance(product_id);
```

---

## 6. Sample Data Queries

### Get Top 10 Products by Revenue

```sql
SELECT 
    p.name,
    SUM(oi.subtotal) as revenue,
    SUM(oi.quantity) as quantity
FROM products p
JOIN order_items oi ON p.id = oi.product_id
JOIN orders o ON oi.order_id = o.id
WHERE o.order_date >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY p.id, p.name
ORDER BY revenue DESC
LIMIT 10;
```

### Calculate Customer RFM Scores

```sql
WITH customer_metrics AS (
    SELECT 
        c.id,
        CURRENT_DATE - MAX(o.order_date)::date as recency_days,
        COUNT(o.id) as frequency,
        SUM(o.total_amount) as monetary
    FROM customers c
    LEFT JOIN orders o ON c.id = o.customer_id
    WHERE o.order_date >= CURRENT_DATE - INTERVAL '1 year'
    GROUP BY c.id
)
SELECT 
    id,
    NTILE(5) OVER (ORDER BY recency_days DESC) as recency_score,
    NTILE(5) OVER (ORDER BY frequency) as frequency_score,
    NTILE(5) OVER (ORDER BY monetary) as monetary_score
FROM customer_metrics;
```

---

**Document Owner:** COO  
**Created by:** Cascade AI  
**Date:** 24/11/2025  
**Version:** 1.0
