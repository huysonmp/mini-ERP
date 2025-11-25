# 001 - Project Overview: OIDD_Rec1

## 1. Executive Summary

**OIDD_Rec1** là hệ thống Mini ERP được thiết kế đặc biệt cho doanh nghiệp bán lẻ mẹ bé, tập trung vào vai trò **Chief Operating Officer (COO)** trong quản lý vận hành và chuỗi cung ứng.

### Vấn đề cần giải quyết

KiotViet (hệ thống POS hiện tại) thiếu các tính năng phân tích nâng cao:
- ❌ Không có RFM Analysis (phân khúc khách hàng)
- ❌ Không có Cohort Analysis (retention tracking)
- ❌ Không có Demand Forecasting (dự báo nhu cầu)
- ❌ Không có Product Affinity (sản phẩm mua cùng)
- ❌ Không có ABC Analysis (phân loại sản phẩm)
- ❌ Không có Supply Chain KPIs (inventory turnover, etc.)
- ❌ Không có Smart Alerts (cảnh báo tự động)

### Giải pháp

Xây dựng **Data Analytics Layer** trên KiotViet:
┌─────────────────────────────────────────┐ │ OIDD_Rec1 (Analytics) │ │ ┌─────────────────────────────────┐ │ │ │ COO Dashboard & Reports │ │ │ │ - RFM, Cohort, ABC, Affinity │ │ │ │ - Demand Forecasting │ │ │ │ - Smart Alerts │ │ │ └─────────────────────────────────┘ │ │ ↑ │ │ ┌─────────────────────────────────┐ │ │ │ ETL Pipeline │ │ │ │ - Excel Import (Phase 1) │ │ │ │ - API Sync (Phase 2) │ │ │ └─────────────────────────────────┘ │ └─────────────────────────────────────────┘ ↑ ┌─────────────────────────────────────────┐ │ KiotViet POS System │ │ - Orders, Products, Customers │ │ - Inventory, Invoices, Branches │ └─────────────────────────────────────────┘


---

## 2. OIDD Framework Mapping

Dự án dựa trên **Operations Management Track** từ Wharton MBA:

### OIDD 6110: Quality & Productivity
**Áp dụng:**
- Order fulfillment rate
- Order accuracy rate
- Return/refund rate
- Orders per employee
- Warehouse utilization

**Features:**
- Quality metrics dashboard
- Productivity KPIs
- Process efficiency tracking

---

### OIDD 6120: Business Analytics
**Áp dụng:**
- Descriptive analytics (Sales trends, customer behavior)
- Diagnostic analytics (Root cause analysis)
- Predictive analytics (Demand forecasting)
- Prescriptive analytics (Optimization recommendations)

**Features:**
- RFM Analysis
- Cohort Analysis
- ABC Analysis
- Product Affinity Analysis
- Demand Forecasting (Phase 2)

---

### OIDD 6150: Operations Strategy
**Áp dụng:**
- Strategic KPI dashboard
- Capacity planning
- Competitive benchmarking

**Features:**
- Inventory turnover ratio
- Cash-to-cash cycle
- GMROI (Gross Margin ROI)
- Perfect order rate

---

### OIDD 6730: Global Supply Chain Management
**Áp dụng:**
- Supplier management
- Inventory optimization
- Logistics & distribution

**Features:**
- Supplier performance scorecard
- ABC/XYZ inventory analysis
- Safety stock calculation
- Reorder point optimization
- Dead stock identification

---

### OIDD 6970: Retail Supply Chain Management
**Áp dụng:**
- Category management (Mẹ bé: Sữa, Tã, Đồ chơi, etc.)
- Omnichannel operations
- Promotional planning

**Features:**
- Category performance analysis
- Shelf space optimization
- Promotion effectiveness
- Price elasticity

---

### OIDD 6580: Service Operations Management
**Áp dụng:**
- Service level monitoring
- Customer satisfaction tracking

**Features:**
- CSAT, NPS tracking
- Response time monitoring
- SLA compliance

---

## 3. Business Context

### Quy mô doanh nghiệp

| Metric | Value | Note |
|--------|-------|------|
| **Doanh thu** | ~50-100 tỷ VND/năm | Ước tính từ 1M đơn |
| **Đơn hàng** | 1M đơn/năm | ~2,740 đơn/ngày |
| **Khách hàng** | 200K active | Mua trong 12 tháng |
| **Sản phẩm** | 2,000 SKUs | Bao gồm variants |
| **Chi nhánh** | 7-8 locations | Multi-location |
| **Nhân viên** | ~50-100 người | Ước tính |

### Ngành hàng: Mẹ & Bé

**Đặc điểm:**
- High frequency purchases (sữa, tã)
- Seasonal patterns (Tết, Black Friday, 1/6)
- Customer lifecycle (thai kỳ → 0-6 tháng → 6-12 tháng → 1-3 tuổi)
- High customer loyalty potential
- Price sensitive
- Quality conscious

**Top Categories:**
1. Sữa công thức (Milk formula)
2. Tã giấy (Diapers)
3. Đồ chơi (Toys)
4. Quần áo (Clothing)
5. Đồ dùng (Baby gear)
6. Thực phẩm ăn dặm (Baby food)

---

## 4. Project Objectives

### Primary Goals

1. **Data-Driven Decision Making**
   - COO có dashboard tổng quan mỗi sáng
   - Insights tự động thay vì phải tự tính Excel
   - Phát hiện vấn đề sớm qua alerts

2. **Supply Chain Optimization**
   - Giảm tồn kho chết (dead stock)
   - Tăng inventory turnover
   - Tối ưu reorder point
   - Giảm out-of-stock

3. **Customer Intelligence**
   - Phân khúc khách hàng (RFM)
   - Dự đoán churn
   - Tăng retention rate
   - Personalized marketing

4. **Operational Excellence**
   - Tăng order fulfillment rate
   - Giảm order processing time
   - Tăng productivity per employee

### Success Criteria (MVP)

- [ ] Import được 3 năm data từ Excel (<10 phút)
- [ ] Dashboard load <5 giây
- [ ] 10+ KPIs tự động tính
- [ ] RFM segmentation cho 200K customers
- [ ] ABC analysis cho 2K SKUs
- [ ] Export reports (PDF, Excel)
- [ ] Smart alerts qua Zalo
- [ ] 100% Vietnamese UI

---

## 5. Stakeholders

### Primary User: COO (1 person, multi-role)

**Daily Tasks:**
- 8:00 AM: Xem dashboard tổng quan
- 9:00 AM: Check alerts (tồn kho, đơn hàng bất thường)
- 10:00 AM: Phân tích sales performance theo branch
- 11:00 AM: Review supplier performance
- 2:00 PM: Customer segmentation cho campaign
- 4:00 PM: Inventory planning
- 5:00 PM: Export reports cho meeting

**Pain Points:**
- Mất nhiều thời gian export data từ KiotViet
- Phải tự tính toán trên Excel
- Không có cảnh báo tự động
- Khó phát hiện trends và patterns
- Không thể dự báo nhu cầu

**Expected Benefits:**
- Tiết kiệm 2-3 giờ/ngày
- Quyết định nhanh hơn dựa trên data
- Phát hiện vấn đề sớm
- Tăng doanh thu 10-15% (optimize inventory)
- Giảm tồn kho 20-30%

---

## 6. Scope

### In Scope (MVP - 38 days)

✅ **Phase 1: Data Foundation (Week 1-4)**
- Excel file upload (7 file types)
- Data validation & cleansing
- PostgreSQL database setup
- Basic ETL pipeline
- COO dashboard (10 KPIs)

✅ **Phase 2: Analytics (Week 5-8)**
- RFM Analysis
- Cohort Analysis
- ABC Analysis
- Product Affinity
- Branch comparison
- Export PDF/Excel

✅ **Phase 3: Automation (Week 9-12)**
- Smart Alerts (Zalo)
- Daily auto-reports
- Inventory alerts
- Anomaly detection

### Out of Scope (Post-MVP)

❌ **Phase 4: KiotViet API** (After 1/1/2026)
- API integration
- Auto-sync every 4 hours
- Real-time updates

❌ **Phase 5: AI Features** (Q1-Q2 2026)
- Demand Forecasting
- Chatbot Assistant
- Recommendation Engine
- Churn Prediction
- Dynamic Pricing

❌ **Not Planned**
- Mobile app
- Multi-user/multi-tenant
- E-commerce integration (Shopee, Lazada)
- Accounting features (đã có KiotViet)
- POS features (đã có KiotViet)

---

## 7. Constraints & Assumptions

### Constraints

1. **Timeline:** 38 days to MVP (aggressive)
2. **Resources:** 1 junior developer (1-2 years exp)
3. **Budget:** Minimal (open-source stack)
4. **Infrastructure:** Single Windows 11 machine
5. **Users:** 1 person only

### Assumptions

1. KiotViet data quality is good (>95% accurate)
2. Excel exports from KiotViet are consistent format
3. 3 years historical data is available
4. Developer has basic Python + SQL knowledge
5. No need for high availability (single user)
6. Local deployment is acceptable (no cloud)
7. Manual backup is sufficient

### Risks

| Risk | Probability | Impact | Mitigation |
|------|-------------|--------|------------|
| Timeline too aggressive | High | High | Phased delivery, cut features |
| Excel format changes | Medium | Medium | Flexible parser, validation |
| Data quality issues | Medium | High | Data cleansing pipeline |
| Developer skill gap | Medium | Medium | Good documentation, AI assist |
| Scope creep | High | High | Strict scope control |

---

## 8. Non-Functional Requirements

### Performance
- Dashboard load: <5 seconds
- Data import: <10 minutes (1M records)
- Report generation: <30 seconds
- Concurrent users: 1 (no concurrency needed)

### Usability
- 100% Vietnamese UI
- Intuitive navigation
- Minimal training required
- Responsive design (1920x1080 primary)

### Reliability
- Uptime: 99% (local machine dependent)
- Data accuracy: 99.9%
- No data loss during import

### Security
- No encryption (local network)
- No authentication (single user)
- Manual backup

### Maintainability
- Clean code structure
- Comprehensive documentation
- Easy to extend features
- AI-friendly codebase

---

## 9. Success Metrics (Post-Launch)

### Usage Metrics
- Daily active usage: 5+ days/week
- Average session time: 30+ minutes
- Features used: 80%+ of available features

### Business Impact (3 months post-launch)
- Time saved: 2-3 hours/day
- Inventory turnover: +15%
- Out-of-stock rate: -30%
- Dead stock: -25%
- Customer retention: +10%
- Decision speed: 50% faster

### Technical Metrics
- Bug rate: <5 bugs/month
- Dashboard load time: <5s (maintained)
- Data sync success rate: >99%

---

## 10. Next Steps

1. ✅ Review and approve this URS
2. ⏭️ Read detailed technical specs (002-013)
3. ⏭️ Setup development environment (012)
4. ⏭️ Start Week 1 development (013)

---

**Document Owner:** COO  
**Created by:** Cascade AI  
**Date:** 24/11/2025  
**Version:** 1.0  
**Status:** Draft → Awaiting Approval