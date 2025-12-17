# Tổng quan sub-project 14_store – Quản lý & vận hành 10 cửa hàng

## 1. Mục tiêu của 14_store
- Xây dựng **hệ thống tài liệu vận hành chuẩn** cho chuỗi ~10 cửa hàng.
- Áp dụng tư duy **ISO / SOP / Best practice ngành bán lẻ** vào thực tế Mini ERP.
- Giảm phụ thuộc vào cá nhân, tăng khả năng **nhân bản cửa hàng mới**.
- Tạo nền tảng để **đào tạo nhanh** nhân sự cửa hàng (store manager, nhân viên mới).

## 2. Phạm vi
- Tập trung vào **hoạt động tại cửa hàng**:
  - Vận hành ca làm việc.
  - Quản lý hàng hóa, tồn kho, trưng bày.
  - Bán hàng, chăm sóc khách, xử lý khiếu nại.
  - Quản lý tiền mặt, công nợ, doanh thu.
  - Quản lý nhân sự cửa hàng.
- Không đi sâu vào phần **kỹ thuật hệ thống**, Dev, hạ tầng (đã có ở các thư mục khác).

## 3. Gợi ý cấu trúc thư mục 14_store

- `1400_overview_store_ops.md` – Tổng quan sub-project, phạm vi, cấu trúc, roadmap.
- `1410_store_philosophy_and_principles.md` – Triết lý vận hành chuỗi cửa hàng.
- `1420_store_operations_model.md` – Mô hình vận hành chuẩn của 1 cửa hàng.
- `1430_sop_daily_weekly_monthly.md` – Bộ SOP theo tần suất (ngày/tuần/tháng).
- `1440_store_roles_and_competencies.md` – Vai trò & năng lực chuẩn (Store team).
- `1450_store_kpi_and_scorecard.md` – Bộ KPI & thẻ điểm đánh giá cửa hàng.
- `1460_store_audit_and_checklists.md` – Checklist audit, walkthrough, mystery shopper.
- `1470_training_and_onboarding.md` – Tài liệu đào tạo & onboarding nhân sự cửa hàng.
- `1480_incident_and_risk_management.md` – Xử lý sự cố, rủi ro, khiếu nại.
- `1490_continuous_improvement_store.md` – Cải tiến liên tục, Kaizen tại cửa hàng.

>Tên file có thể được điều chỉnh để khớp với naming convention chung của dự án.

## 4. Nguyên tắc xây dựng tài liệu (theo tinh thần ISO & best practice)
- **Rõ ràng – Ngắn gọn – Thực dụng**: ưu tiên những gì người ở cửa hàng dùng được ngay.
- **Một quy trình = một mục tiêu rõ ràng + một người chịu trách nhiệm chính (RACI).**
- **Phiên bản hóa tài liệu**: mỗi tài liệu nên có thông tin version, ngày cập nhật, người phê duyệt.
- **Dễ training**: tài liệu nên chuyển hóa được thành checklist, slide training, video script.

## 5. Cách quản lý 14_store như một sub-project

### 5.1. Deliverable chính
- Bộ tài liệu `.md` trong thư mục `14_store` tương ứng với các mảng:
  - Triết lý & nguyên tắc vận hành.
  - Mô hình vận hành & sơ đồ quy trình.
  - SOP chi tiết theo ca/ngày/tuần/tháng/quý.
  - Bộ KPI, báo cáo và scorecard.
  - Bộ checklist kiểm tra cửa hàng.
  - Bộ tài liệu đào tạo & onboarding.
  - Bộ hướng dẫn xử lý sự cố, rủi ro.

### 5.2. Vai trò / Stakeholder
- Người sở hữu chính (Owner): thường là **Head of Operations** / **Store Ops Manager**.
- Người tham gia:
  - Đại diện 1–2 Store Manager để phản biện tính thực tế.
  - Đại diện Finance/Accounting (phần tiền & tồn kho).
  - Đại diện HR (phần năng lực & đào tạo).

### 5.3. Lộ trình triển khai (gợi ý)
- **Phase 1 – Foundation (2–4 tuần):**
  - Xác định triết lý vận hành & mô hình chuẩn của 1 cửa hàng.
  - Vẽ các luồng chính: mở cửa – bán hàng – tồn kho – chốt ca – đóng cửa.
- **Phase 2 – SOP & Checklist (4–8 tuần):**
  - Viết SOP theo luồng.
  - Chuyển SOP thành checklist dễ dùng tại cửa hàng.
  - Thử nghiệm ở 1–2 cửa hàng pilot.
- **Phase 3 – KPI & Training (4 tuần):**
  - Định nghĩa bộ KPI & scorecard cửa hàng.
  - Thiết kế tài liệu training & quy trình onboarding.
- **Phase 4 – Rollout & Improvement (liên tục):**
  - Rollout ra các cửa hàng còn lại.
  - Thu feedback, cải tiến định kỳ (quý / nửa năm).

## 6. Kết nối 14_store với các thư mục khác trong dự án
- Liên kết với `10_business_value_and_roi`: dùng KPI & case thực tế cửa hàng để chứng minh giá trị.
- Liên kết với `11_checklists_and_templates`: tái sử dụng hoặc đồng bộ checklist.
- Liên kết với `5_ops_run`: đảm bảo tài liệu vận hành cửa hàng ăn khớp với vận hành toàn hệ thống.
- Liên kết với `4_know`: trích dẫn các best practice, tài liệu chuẩn ngành, ISO.

---

Bạn có thể bắt đầu bằng việc mở lần lượt từng file gợi ý (1410, 1420, 1430,...) và mình sẽ cùng bạn xây nội dung chi tiết cho từng phần, theo đúng bối cảnh chuỗi ~10 cửa hàng của bạn.
