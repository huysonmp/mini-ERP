# Tổng quan sub-project 15_mkt – Marketing Automation cho Mini ERP

## 1. Mục tiêu của 15_mkt
- **Tự động hóa tối đa** các công việc lặp lại của phòng Marketing.
- Kết nối chặt chẽ với **Mini ERP** và các kênh bán/marketing (Facebook, Zalo, email, sàn TMĐT…).
- Giảm thao tác tay, giảm lỗi người dùng, tăng **tốc độ triển khai chiến dịch**.
- Tạo nền tảng dữ liệu để **đo lường end-to-end**: từ tiếp cận → tương tác → đơn hàng → khách hàng quay lại.

## 2. Phạm vi
- Tập trung vào các mảng sau của phòng Marketing:
  - Lên kế hoạch chiến dịch & lịch nội dung (content calendar).
  - Thu lead, chăm sóc lead & nuôi dưỡng (nurturing).
  - Chăm sóc khách hàng cũ (winback, retention, cross-sell, upsell).
  - Gửi tin tự động (email, SMS, Zalo OA, thông báo in-app nếu có).
  - Báo cáo & dashboard marketing (theo kênh, chiến dịch, hành trình khách hàng).
- 15_mkt **không** xử lý chi tiết nội dung chiến dịch (đã có phần `13_Kinh doanh/040_marketing_playbook.md`), mà tập trung vào **cách tự động hóa và triển khai trên hệ thống**.

## 3. Gợi ý cấu trúc thư mục 15_mkt

- `1500_overview_marketing_automation.md` – Tổng quan sub-project, mục tiêu, phạm vi, cấu trúc.
- `1510_marketing_automation_goals_and_principles.md` – Mục tiêu chi tiết & nguyên tắc thiết kế automation.
- `1520_marketing_process_inventory.md` – Danh mục các quy trình/công việc marketing hiện tại & ưu tiên tự động hóa.
- `1530_marketing_automation_architecture.md` – Kiến trúc hệ thống, luồng dữ liệu, tích hợp công cụ.
- `1540_campaign_and_journey_automation.md` – Thiết kế flow/tự động hóa cho chiến dịch & hành trình khách hàng.
- `1550_lead_and_customer_data_flows.md` – Dòng dữ liệu lead/khách hàng, phân khúc, scoring (nếu có).
- `1560_automation_kpis_and_monitoring.md` – Chỉ số đo lường & hệ thống cảnh báo/giám sát.
- `1570_automation_playbooks_and_recipes.md` – Bộ playbook/"công thức" automation theo use case (ví dụ: giỏ hàng bỏ quên, sinh nhật, khách ngủ quên…).
- `1580_automation_backlog_and_roadmap.md` – Backlog tính năng & lộ trình triển khai automation.

>Tên file có thể điều chỉnh để khớp naming convention chung; đây là khung ban đầu để quản lý dễ và có chỗ đặt từng loại tài liệu.

## 4. Kết nối 15_mkt với các phần khác của dự án
- **Với `13_Kinh doanh/040_marketing_playbook.md`:**
  - 040 định nghĩa *kênh & kịch bản marketing*.
  - 15_mkt định nghĩa *cách biến các kịch bản đó thành flow automation trên hệ thống*.
- **Với `14_store`:**
  - Chia sẻ dữ liệu khách & hành vi tại cửa hàng để nuôi automation (ví dụ: sau khi mua tại store → kích hoạt flow chăm sóc).
- **Với `10_business_value_and_roi`:**
  - Dùng kết quả automation để chứng minh giá trị (giảm chi phí/lead, tăng tỉ lệ quay lại…).

## 5. Hướng triển khai 15_mkt như một sub-project

### 5.1. Deliverable chính
- Bộ tài liệu `.md` trong `15_mkt` bao gồm:
  - Bản đồ quy trình & luồng dữ liệu marketing.
  - Thiết kế kiến trúc & tích hợp công cụ.
  - Tập hợp flow automation chuẩn (email/SMS/Zalo/etc.).
  - Bộ KPI & dashboard cần có.
  - Backlog & roadmap tự động hóa.

### 5.2. Phase triển khai (gợi ý)
- **Phase 1 – Inventory & ưu tiên:**
  - Liệt kê toàn bộ công việc marketing hiện tại, chấm điểm độ lặp lại & impact.
- **Phase 2 – Thiết kế kiến trúc & data:**
  - Xác định nguồn dữ liệu, event, phân khúc, tích hợp tool.
- **Phase 3 – Xây automation cho use case ưu tiên cao:**
  - Ví dụ: chăm sóc khách mới, sinh nhật, giỏ hàng bỏ quên, winback.
- **Phase 4 – Mở rộng & tối ưu:**
  - Thêm use case, A/B test, tối ưu KPI.
