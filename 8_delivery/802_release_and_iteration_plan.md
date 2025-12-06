# 802. Kế hoạch release & iteration
 
## 1. Mục tiêu
 
- Xác định các **phase/sprint**, mốc UAT, pilot, rollout.
 
## 2. Các phase chính (draf)
 
Căn theo `2_design/203_mini_erp_modules_design.md` và `202_data_kpi_backbone_design.md`:
 
| Phase | Thời gian dự kiến | Phạm vi chính | Kết quả mong đợi |
|-------|-------------------|---------------|------------------|
| Phase 1 – Data & KPI Foundation | Tháng 1–2 | Data mart cơ bản (Fact_Sales, Dim_Date/Store/Product), 5–7 KPI backbone, COO dashboard v1 | CEO/COO xem được doanh thu, GM%, stock-out, OTD, lệch COD ở mức chấp nhận được |
| Phase 2 – O2C @ Store + Inventory | Tháng 3–4 | Module O2C tại cửa hàng (pilots), Inventory & Warehouse cho DC + 1–2 shop, Last-mile & COD tối thiểu | Thử nghiệm luồng O2C mới, tồn kho & COD kiểm soát hơn tại vài shop pilot |
| Phase 3 – P2P + Finance Lite + Mở rộng | Tháng 5–6 | P2P & Replenishment, Finance Lite, rollout dần cho toàn chuỗi | Chuỗi có báo cáo quản trị tài chính tốt hơn, P2P & tồn kho được điều phối dựa trên KPI |
 
Các mốc UAT/pilot quan trọng sẽ nằm trong từng phase bên dưới.
 
## 3. Kế hoạch theo sprint (ví dụ)
 
- Mỗi sprint 2 tuần, kết thúc bằng **demo + UAT hẹp**.
- Ví dụ cho Phase 1:
  - Sprint 1: ETL đơn giản từ POS → bảng staging + Fact_Sales, Dim_Date/Store/Product.
  - Sprint 2: Tính KPI doanh thu, GM%, stock-out, các view phục vụ dashboard.
  - Sprint 3: Xây COO dashboard v1 + refine KPI/backbone.
 
## 4. Mốc UAT, pilot, rollout
 
- **UAT nội bộ**:
  - Sau mỗi phase, Key Users (Head Ops, Finance Lead, Store Manager pilot) review flow & KPI.
- **Pilot giới hạn**:
  - Phase 2: chọn 2–3 shop pilot để áp dụng module O2C + Inventory mới.
- **Rollout rộng**:
  - Sau khi pilot ổn (2–4 tuần), rollout dần cho các shop còn lại theo checklist ở `11_checklists_and_templates/1101_store_rollout_checklist.md`.
