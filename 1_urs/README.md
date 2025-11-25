# OIDD_Rec1 - User Requirements Specification (URS)

## 📚 Tài liệu Đặc tả Yêu cầu Phần mềm

Dự án: **OIDD_Rec1 - Mini ERP cho Bán lẻ Mẹ Bé**  
Version: 1.0  
Date: 24/11/2025  
Target MVP: 01/01/2026 (38 days)

---

## 🎯 Mục đích

Xây dựng hệ thống ERP mini phục vụ vai trò COO trong quản lý vận hành doanh nghiệp bán lẻ mẹ bé với:
- 1 triệu đơn hàng/năm
- 200K khách hàng active
- 2000 SKUs
- 7-8 chi nhánh

Hệ thống dựa trên khung kiến thức **OIDD Operations Management** từ Wharton MBA.

---

## 📂 Cấu trúc Tài liệu

| File | Mô tả | Độ ưu tiên |
|------|-------|-----------|
| `001_project_overview.md` | Tổng quan dự án + OIDD framework | ⭐⭐⭐ |
| `002_technical_architecture.md` | Flutter + FastAPI + PostgreSQL | ⭐⭐⭐ |
| `003_data_model.md` | Database schema chi tiết | ⭐⭐⭐ |
| `004_excel_import_specs.md` | Excel upload specifications (Phase 1) | ⭐⭐⭐ |
| `005_kiotviet_integration.md` | API integration specs (Phase 2) | ⭐⭐ |
| `006_coo_dashboard_specs.md` | Dashboard requirements | ⭐⭐⭐ |
| `007_operations_kpis.md` | 22 KPIs + calculations | ⭐⭐⭐ |
| `008_supply_chain_module.md` | Inventory, supplier management | ⭐⭐ |
| `009_analytics_reports.md` | RFM, Cohort, ABC, Affinity | ⭐⭐ |
| `010_smart_alerts_specs.md` | Alert rules + Zalo integration | ⭐⭐ |
| `011_ai_roadmap.md` | AI features phased approach | ⭐ |
| `012_deployment_guide.md` | Setup instructions | ⭐⭐⭐ |
| `013_development_roadmap.md` | Week-by-week plan | ⭐⭐⭐ |

---

## 🏗️ Tech Stack

- **Frontend:** Flutter Web
- **Backend:** Python FastAPI
- **Database:** PostgreSQL 15+
- **Deployment:** Windows 11 Local (localhost:3000)
- **Language:** Vietnamese 100%

---

## 📅 Development Phases

### Phase 1: Excel Import + Basic Dashboard (Week 1-4)
- Excel file upload (Products, Invoices, Customers, etc.)
- Data validation & ETL
- Basic COO dashboard
- Top 10 KPIs

### Phase 2: Analytics + Reports (Week 5-8)
- RFM Analysis
- Cohort Analysis
- ABC Analysis
- Product Affinity
- Export PDF/Excel

### Phase 3: Automation + Alerts (Week 9-12)
- Smart Alerts (Zalo)
- Auto daily reports
- Inventory alerts
- Anomaly detection

### Phase 4: KiotViet API (Post-MVP)
- API integration
- Auto-sync every 4 hours
- Real-time updates

### Phase 5: AI Features (Future)
- Demand Forecasting
- Chatbot Assistant
- Recommendation Engine

---

## 👤 User Profile

**Single User - Multi-role:**
- COO (Strategic decisions)
- Operations Manager (Daily operations)
- Supply Chain Manager (Inventory, suppliers)
- Sales Manager (Sales performance)
- Marketing Manager (Customer analytics)
- Accountant (Financial reports)
- Store Manager (Branch analysis)
- Analyst (Custom reports)

---

## 📊 Data Scale

- **Orders:** 1M/year (~2,740/day)
- **Customers:** 200K active
- **Products:** 2,000 SKUs (with variants)
- **Branches:** 7-8 locations
- **Historical Data:** 3 years
- **Sync Frequency:** Every 4 hours (post-MVP)

---

## 🎯 Success Metrics

- Dashboard load time: <5 seconds
- Data import time: <10 minutes for 1M records
- Report generation: <30 seconds
- 100% Vietnamese UI
- Zero data loss during import

---

## 📖 Cách sử dụng tài liệu này

1. **Developers:** Đọc theo thứ tự 001 → 013
2. **AI Agents:** Focus vào 003 (Data Model), 004 (Excel Import), 006 (Dashboard)
3. **COO/Stakeholders:** Đọc 001, 006, 007, 013

---

## 🔄 Version History

| Version | Date | Changes | Author |
|---------|------|---------|--------|
| 1.0 | 24/11/2025 | Initial URS | Cascade AI |

---

## 📞 Contact & Support

- Project Owner: COO
- Development: Self (Junior, 1-2 years exp)
- AI Assistant: Cascade