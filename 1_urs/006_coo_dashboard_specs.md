# 006 - COO Dashboard Specifications

## 1. Dashboard Layout

```
┌─────────────────────────────────────────────────────────────┐
│  🏠 OIDD_Rec1 - COO Command Center    📅 24/11/2025  14:30 │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  📊 Tổng quan hôm nay                                       │
│  ┌──────────────┬──────────────┬──────────────┬──────────┐ │
│  │ Doanh thu    │ Đơn hàng     │ Khách hàng   │ AOV      │ │
│  │ 45.2M ↑12%   │ 2,847 ↑8%    │ 1,234 ↑5%    │ 15.9K ↓3%│ │
│  └──────────────┴──────────────┴──────────────┴──────────┘ │
│                                                              │
│  📈 Biểu đồ doanh thu 30 ngày                               │
│  ┌────────────────────────────────────────────────────────┐ │
│  │  [Line chart showing revenue trend]                    │ │
│  └────────────────────────────────────────────────────────┘ │
│                                                              │
│  ⚠️ Cảnh báo (3)                                            │
│  • 23 SKU dưới mức tồn kho an toàn                          │
│  • Chi nhánh Q3 doanh thu giảm 15% so với tuần trước       │
│  • 5 sản phẩm không bán được trong 30 ngày                  │
│                                                              │
│  🏆 Top 5 sản phẩm bán chạy                                 │
│  1. Sữa Enfamil 900g - 234 đơn - 105.3M                     │
│  2. Tã Pampers S88 - 189 đơn - 60.5M                        │
│  3. Bình sữa Pigeon - 156 đơn - 28.1M                       │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

## 2. Key Performance Indicators (KPIs)

### Daily KPIs (Xem hàng ngày)

1. **Doanh thu hôm nay**
   - Value: VND
   - Comparison: vs yesterday, vs same day last week
   - Trend: ↑↓ percentage

2. **Số đơn hàng**
   - Value: Count
   - Comparison: vs yesterday
   - Target: Daily target

3. **Khách hàng mới**
   - Value: Count
   - Comparison: vs yesterday

4. **Average Order Value (AOV)**
   - Formula: Total Revenue / Order Count
   - Comparison: vs last 7 days average

5. **Out-of-stock SKUs**
   - Value: Count
   - Alert: If > 20

### Weekly KPIs

6. **Inventory Turnover**
   - Formula: COGS / Average Inventory
   - Target: > 8x per year

7. **Perfect Order Rate**
   - Formula: (Orders without issues / Total Orders) × 100%
   - Target: > 95%

8. **Customer Retention Rate**
   - Formula: ((CE - CN) / CS) × 100%
   - Target: > 70%

### Monthly KPIs

9. **Gross Margin %**
   - Formula: ((Revenue - COGS) / Revenue) × 100%
   - Target: > 25%

10. **Cash-to-Cash Cycle**
    - Formula: DIO + DSO - DPO
    - Target: < 35 days

## 3. Charts & Visualizations

### 3.1 Revenue Trend (Line Chart)
- X-axis: Date (last 30 days)
- Y-axis: Revenue (VND)
- Multiple lines: Total, by Branch

### 3.2 Category Performance (Bar Chart)
- X-axis: Categories
- Y-axis: Revenue
- Color: By margin %

### 3.3 Branch Comparison (Radar Chart)
- Dimensions: Revenue, Orders, Customers, AOV, Margin
- Multiple series: Each branch

### 3.4 Customer Segments (Pie Chart)
- RFM segments distribution
- Champions, Loyal, At Risk, etc.

## 4. Filters & Controls

- **Date Range:** Today, Yesterday, Last 7 days, Last 30 days, Custom
- **Branch:** All, CN01, CN02, ...
- **Category:** All, Sữa, Tã, Đồ chơi, ...
- **Refresh:** Auto (5 min), Manual

## 5. API Endpoints

```
GET /api/v1/dashboard/overview
  ?date_from=2024-11-01
  &date_to=2024-11-30
  &branch_id=1

Response: {
  "kpis": {
    "revenue_today": 45200000,
    "revenue_yesterday": 40300000,
    "revenue_change_pct": 12.2,
    "orders_today": 2847,
    ...
  },
  "charts": {
    "revenue_trend": [...],
    "category_performance": [...],
    ...
  },
  "alerts": [...]
}
```

---

**Document Owner:** COO  
**Created by:** Cascade AI  
**Date:** 24/11/2025
