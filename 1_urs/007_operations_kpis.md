# 007 - Operations KPIs: 22 Chỉ số Quan trọng

## 1. Strategic KPIs (OIDD 6150)

### 1.1 Revenue Growth Rate
**Formula:** `((Current Period Revenue - Previous Period Revenue) / Previous Period Revenue) × 100%`
**Target:** > 15% YoY
**Frequency:** Monthly

### 1.2 Gross Margin %
**Formula:** `((Revenue - COGS) / Revenue) × 100%`
**Target:** > 25%
**Frequency:** Monthly

### 1.3 Operating Margin %
**Formula:** `(Operating Income / Revenue) × 100%`
**Target:** > 10%
**Frequency:** Monthly

### 1.4 GMROI (Gross Margin Return on Investment)
**Formula:** `Gross Margin / Average Inventory Cost`
**Target:** > 3.0
**Frequency:** Monthly

---

## 2. Supply Chain KPIs (OIDD 6730)

### 2.1 Inventory Turnover Ratio
**Formula:** `COGS / Average Inventory`
**Target:** > 8x per year
**Frequency:** Monthly

### 2.2 Days Inventory Outstanding (DIO)
**Formula:** `(Average Inventory / COGS) × 365`
**Target:** < 45 days
**Frequency:** Monthly

### 2.3 Cash-to-Cash Cycle Time
**Formula:** `DIO + DSO - DPO`
**Target:** < 35 days
**Frequency:** Monthly

### 2.4 Perfect Order Rate
**Formula:** `(Orders delivered complete, on-time, damage-free / Total Orders) × 100%`
**Target:** > 95%
**Frequency:** Weekly

### 2.5 Supplier On-Time Delivery %
**Formula:** `(On-time Deliveries / Total Deliveries) × 100%`
**Target:** > 90%
**Frequency:** Monthly

### 2.6 Out-of-Stock Rate
**Formula:** `(SKUs out of stock / Total SKUs) × 100%`
**Target:** < 2%
**Frequency:** Daily

---

## 3. Quality & Productivity KPIs (OIDD 6110)

### 3.1 Order Fulfillment Rate
**Formula:** `(Orders fulfilled / Total Orders) × 100%`
**Target:** > 98%
**Frequency:** Daily

### 3.2 Order Accuracy Rate
**Formula:** `(Orders without errors / Total Orders) × 100%`
**Target:** > 99%
**Frequency:** Weekly

### 3.3 Return/Refund Rate
**Formula:** `(Returned Orders / Total Orders) × 100%`
**Target:** < 3%
**Frequency:** Weekly

### 3.4 Revenue per Employee
**Formula:** `Total Revenue / Number of Employees`
**Target:** > 1B VND/employee/year
**Frequency:** Monthly

### 3.5 Orders per Labor Hour
**Formula:** `Total Orders / Total Labor Hours`
**Target:** > 5 orders/hour
**Frequency:** Weekly

### 3.6 Warehouse Utilization %
**Formula:** `(Used Space / Total Space) × 100%`
**Target:** 70-85%
**Frequency:** Monthly

---

## 4. Customer KPIs (OIDD 6970)

### 4.1 Customer Retention Rate
**Formula:** `((CE - CN) / CS) × 100%`
- CE = Customers at end of period
- CN = New customers acquired
- CS = Customers at start of period
**Target:** > 70%
**Frequency:** Monthly

### 4.2 Customer Churn Rate
**Formula:** `(Customers Lost / Total Customers at Start) × 100%`
**Target:** < 5% per month
**Frequency:** Monthly

### 4.3 Net Promoter Score (NPS)
**Formula:** `% Promoters - % Detractors`
**Target:** > 50
**Frequency:** Quarterly

### 4.4 Average Order Value (AOV)
**Formula:** `Total Revenue / Number of Orders`
**Target:** > 200K VND
**Frequency:** Daily

### 4.5 Customer Lifetime Value (CLV)
**Formula:** `(Average Purchase Value × Purchase Frequency × Customer Lifespan)`
**Target:** > 5M VND
**Frequency:** Quarterly

### 4.6 Customer Acquisition Cost (CAC)
**Formula:** `Total Marketing & Sales Costs / Number of New Customers`
**Target:** < 500K VND
**Frequency:** Monthly

---

## 5. KPI Dashboard Mockup

```
┌─────────────────────────────────────────────────────────────┐
│  📊 KPI Dashboard - Tháng 11/2024                           │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  🎯 Strategic KPIs                                          │
│  ┌──────────────────────────────────────────────────────┐  │
│  │ Revenue Growth    │ Gross Margin  │ GMROI            │  │
│  │ 18.5% ✅          │ 27.3% ✅      │ 3.2 ✅           │  │
│  │ Target: >15%      │ Target: >25%  │ Target: >3.0     │  │
│  └──────────────────────────────────────────────────────┘  │
│                                                              │
│  📦 Supply Chain KPIs                                       │
│  ┌──────────────────────────────────────────────────────┐  │
│  │ Inventory Turnover│ DIO           │ Out-of-Stock     │  │
│  │ 8.7x ✅           │ 42 days ⚠️    │ 1.8% ✅          │  │
│  │ Target: >8x       │ Target: <45   │ Target: <2%      │  │
│  └──────────────────────────────────────────────────────┘  │
│                                                              │
│  ✅ Quality & Productivity KPIs                             │
│  ┌──────────────────────────────────────────────────────┐  │
│  │ Order Fulfillment │ Order Accuracy│ Return Rate      │  │
│  │ 98.5% ✅          │ 99.2% ✅      │ 2.1% ✅          │  │
│  │ Target: >98%      │ Target: >99%  │ Target: <3%      │  │
│  └──────────────────────────────────────────────────────┘  │
│                                                              │
│  👥 Customer KPIs                                           │
│  ┌──────────────────────────────────────────────────────┐  │
│  │ Retention Rate    │ NPS           │ CLV              │  │
│  │ 72% ✅            │ 58 ✅         │ 5.8M ✅          │  │
│  │ Target: >70%      │ Target: >50   │ Target: >5M      │  │
│  └──────────────────────────────────────────────────────┘  │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

## 6. KPI Calculation Schedule

| KPI | Frequency | Calculation Time | Data Source |
|-----|-----------|------------------|-------------|
| Revenue, Orders, AOV | Real-time | On-demand | orders table |
| Inventory Turnover | Daily | 00:00 | inventory, orders |
| RFM Segments | Daily | 01:00 | customers, orders |
| Cohort Analysis | Weekly | Sunday 02:00 | orders |
| ABC Classification | Weekly | Sunday 03:00 | products, orders |
| NPS | Manual | On survey | surveys table |

## 7. API Endpoints

```
GET /api/v1/kpis/strategic
GET /api/v1/kpis/supply-chain
GET /api/v1/kpis/quality
GET /api/v1/kpis/customer
GET /api/v1/kpis/all?date_from=2024-11-01&date_to=2024-11-30
```

---

**Document Owner:** COO  
**Created by:** Cascade AI  
**Date:** 24/11/2025
