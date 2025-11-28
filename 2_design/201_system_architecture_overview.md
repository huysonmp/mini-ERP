# 201. Tổng quan kiến trúc Mini ERP (Python + Data + AI + Modular)

## 1. Mục tiêu tài liệu

- Mô tả **bức tranh kiến trúc tổng thể** của Mini ERP cho chuỗi mẹ & bé:
  - Dựa trên **Python + phân tích dữ liệu** làm lõi.
  - Tích hợp **AI Agent** như "junior dev + trợ lý phân tích".
  - Thiết kế **module hóa** quanh các quy trình chính: O2C, P2P, tồn kho, last-mile, COD, tài chính.
- Kết nối với bộ tài liệu nghiệp vụ ở `1_urs` (JD + KPI + SOP + Org).

## 2. Triết lý kiến trúc

- **Data-first, decision-first**: hệ thống được thiết kế để phục vụ **quyết định của COO/CEO & các Lead**, không phải chỉ để "ghi chép".
- **Python-centric**:
  - Dùng Python cho: ETL, xử lý dữ liệu, mô hình phân tích/dự báo, service logic nhẹ.
- **Modular Mini ERP**:
  - Chia thành các module nhỏ, triển khai từng bước, tránh "big bang ERP".
- **AI-augmented development**:
  - AI Agent hỗ trợ sinh code, sinh test, sinh tài liệu, nhưng **COO/Product Owner** quyết định yêu cầu & quy tắc nghiệp vụ.

## 3. Các lớp trong hệ thống

- **3.1. Lớp Presentation (UI/UX)**
  - Web app nội bộ (dashboard, form nhập liệu tối thiểu).
  - Tận dụng sẵn UI hiện có (POS, Excel/Google Sheet) nếu hợp lý.

- **3.2. Lớp Service / API (Python)**
  - Service xử lý nghiệp vụ chính: tính tồn, quy tắc đặt hàng, tính toán KPI, sinh báo cáo.
  - API REST đơn giản cho frontend, cho các tool khác gọi.

- **3.3. Lớp Data & Analytics**
  - Data warehouse/data mart cho: bán hàng, tồn kho, CTKM, tài chính, khách hàng.
  - Bộ KPI backbone: định nghĩa, logic tính, tầng lưu trữ.

- **3.4. Lớp AI Agent & Automation**
  - Agent hỗ trợ: sinh code, ETL, check chất lượng dữ liệu, running notebook, sinh báo cáo phân tích tự động.

- **3.5. Lớp Tích hợp (Integration)**
  - Kết nối với POS, phần mềm kế toán, các file Excel hiện có.

## 4. Môi trường triển khai (draf)

- Dev / Staging / Production.
- Lựa chọn hosting (on-prem / cloud / VPS) sẽ được mô tả chi tiết sau.

## 5. Liên kết với tài liệu khác

- `202_data_kpi_backbone_design.md`: thiết kế dữ liệu & KPI.
- `203_mini_erp_modules_design.md`: thiết kế module O2C, P2P, COD, v.v.
- `204_ai_agent_dev_workflow.md`: cách dùng AI Agent trong phát triển & vận hành.
