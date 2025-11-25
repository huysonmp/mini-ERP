# 004 - Excel Import Specifications

## 1. Overview

Phase 1 import dữ liệu từ Excel files export từ KiotViet.

## 2. File Formats

### 2.1 Products
- code, name, category, unit_price, cost_price, unit, barcode

### 2.2 Customers  
- code, name, phone, email, address, customer_group

### 2.3 Orders
- code, customer_code, branch_code, order_date, total_amount, discount

### 2.4 Order Items
- order_code, product_code, quantity, unit_price, discount

### 2.5 Inventory
- product_code, branch_code, quantity, reorder_point

### 2.6 Branches
- code, name, address, phone

### 2.7 Employees
- code, name, branch_code, position, phone

## 3. Validation Rules

- Data type validation
- Required fields check
- Foreign key validation
- Business logic validation

## 4. Import API

```
POST /api/v1/upload/excel/{entity_type}
```

Response includes: success count, failed count, error details

---

**Document Owner:** COO  
**Created by:** Cascade AI  
**Date:** 24/11/2025
