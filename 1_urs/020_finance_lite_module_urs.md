# 020 - URS Module Finance Lite (Báo cáo tài chính quản trị)

## 1. Mục tiêu

- Thiết kế module **Finance Lite** đóng vai trò cầu nối giữa:
  - Dữ liệu bán hàng, tồn kho (POS/Mini ERP).
  - Phần mềm kế toán hiện tại.
- Mục tiêu:
  - Cung cấp báo cáo quản trị tài chính nhanh cho CEO/COO/Finance Lead.
  - Đo lường các KPI: doanh thu, GM%, Operating Margin, Cash-to-Cash, GMROI.

## 2. Phạm vi & Giả định

- Phạm vi:
  - Không thay thế phần mềm kế toán.
  - Tập trung vào **báo cáo quản trị** (management reporting) dựa trên dữ liệu đã có.
- Giả định:
  - Kế toán vẫn ghi nhận bút toán chi tiết trên hệ thống hiện tại.
  - Mini ERP đọc dữ liệu tổng hợp từ:
    - POS (doanh thu, giá vốn nếu có).
    - Kế toán (chi phí, công nợ, dòng tiền).

## 3. Vai trò sử dụng

- **Finance & Accounting Lead**
  - Lập & review báo cáo P&L, cashflow, chi phí theo shop/nhóm sản phẩm.
- **CEO/COO**
  - Xem nhanh tình hình lợi nhuận & dòng tiền.
- **Head Ops & Supply**
  - Dùng GMROI, DIO để điều chỉnh chính sách tồn kho.

## 4. Luồng nghiệp vụ chính

### 4.1. Tổng hợp dữ liệu hàng ngày

1. Chạy ETL / job tổng hợp:
   - Doanh thu, số đơn, GM% theo shop.
   - Tồn kho bình quân, giá vốn.
   - Các chi phí chính (nếu có): thuê mặt bằng, lương, marketing, vận hành.
2. Đưa vào bảng dữ liệu quản trị (data mart) để phục vụ dashboard.

### 4.2. Xem báo cáo P&L quản trị

1. Chọn kỳ (tháng/quý/năm), cửa hàng hoặc toàn chuỗi.
2. Hệ thống hiển thị:
   - Doanh thu.
   - Giá vốn.
   - Lãi gộp & GM%.
   - Chi phí theo nhóm (COGS, Opex, Marketing,…).
   - Lợi nhuận hoạt động (Operating Income).

### 4.3. Phân tích Cash-to-Cash

1. Tính toán các thành phần:
   - DIO (Days Inventory Outstanding).
   - DSO (Days Sales Outstanding) – công nợ phải thu.
   - DPO (Days Payable Outstanding) – công nợ phải trả.
2. Tính **Cash-to-Cash Cycle** = DIO + DSO - DPO.
3. Cho phép xem theo thời gian và theo kênh/nhóm sản phẩm.

## 5. Yêu cầu chức năng (Functional Requirements)

- Dashboard tài chính quản trị:
  - P&L đơn giản theo shop & toàn chuỗi.
  - Biểu đồ xu hướng GM%, Operating Margin.
- Bộ lọc theo kỳ, shop, nhóm sản phẩm.
- Export số liệu ra Excel/PDF.

## 6. Yêu cầu dữ liệu & KPI

- Dữ liệu nguồn:
  - Fact_Sales (doanh thu, giá vốn).
  - Bảng chi phí & công nợ từ phần mềm kế toán (import hoặc API).
- KPI liên quan (xem `007_operations_kpis.md`, `4_know/402_kpi_formulas_and_decision_rules.md`):
  - Revenue Growth, Gross Margin %, Operating Margin %, GMROI, Cash-to-Cash Cycle.

## 7. Yêu cầu phi chức năng

- Độ trễ dữ liệu: chấp nhận cập nhật theo ngày (EOD) cho báo cáo quản trị.
- Bảo mật: chỉ Finance Lead, CEO/COO & người được phân quyền mới xem được toàn bộ báo cáo.

## 8. Liên kết tài liệu

- `003_data_model.md`, `2_design/202_data_kpi_backbone_design.md`.
- `007_operations_kpis.md`.
- JD: `017.1.finance_accounting_lead_mrs_hoa.md`, `017.1.accounting_staff.md`.
