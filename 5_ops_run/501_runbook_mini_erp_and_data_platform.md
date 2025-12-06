# 501. Runbook Mini ERP & Data Platform
 
## 1. Mục tiêu
 
- Mô tả **cách vận hành hằng ngày/tuần/tháng** cho Mini ERP + Data & KPI backbone.
- Đảm bảo không phụ thuộc vào cá nhân, ai nhận bàn giao cũng có thể vận hành được.

## 2. Phạm vi hệ thống
 
- Backend Mini ERP (API, service Python).
- Data mart / warehouse (Postgres hoặc tương đương).
- Job ETL lấy dữ liệu từ POS, kế toán, Excel.
- Dashboard BI cho CEO/COO/Lead (Metabase/Power BI/Looker Studio).

## 3. Nhiệm vụ hằng ngày (Daily)
 
Bảng dưới đây là checklist tối thiểu mỗi buổi sáng trước 9h00:
 
| Thời điểm | Việc cần làm | Ai phụ trách chính | Công cụ |
|----------|--------------|---------------------|--------|
| Trước 8h00 | Kiểm tra trạng thái job ETL đêm qua (thành công/thất bại, thời gian chạy) | Data/IT phụ trách hệ thống | Log ETL, scheduler, email/slack alert |
| Trước 8h30 | Kiểm tra dashboard chính: doanh thu, số đơn, stock-out, lệch COD, tồn kho… có dữ liệu đến ngày hôm qua | COO / Head Ops | Dashboard BI |
| Trong ngày | Nếu phát hiện số liệu bất thường (doanh thu bằng 0, tồn âm, KPI lệch lớn) → ghi nhận vào log & thông báo theo quy trình incident | Người phát hiện (CHT, Head, COO) | Nhóm chat / ticket |
 
Khi phát hiện **job ETL lỗi**:
 
1. Ghi nhận sự cố (theo mẫu incident, xem `502_incident_and_support_process.md`).
2. Xem log để xác định bước lỗi (kết nối nguồn, lỗi schema, lỗi dữ liệu…).
3. Thử chạy lại job một lần nếu lỗi tạm thời (mạng, timeout).
4. Nếu vẫn lỗi → escalte cho dev/IT, cập nhật trạng thái cho COO/Head liên quan.

## 4. Nhiệm vụ hằng tuần (Weekly)
 
Thực hiện cố định vào **cuối tuần (ví dụ: chiều thứ 7)** hoặc đầu tuần mới.
 
- **Review KPI tuần**:
  - COO/Head Ops & các Lead họp 30–60 phút xem KPI backbone tuần (doanh thu, GM%, stock-out, tồn chậm/chết, lệch COD, OTD…).
  - Ghi lại **issue về dữ liệu** (thiếu dữ liệu shop nào, chỉ số nào không khớp) vào log cải tiến.
- **Kiểm tra hệ thống & hiệu năng**:
  - Data/IT kiểm tra dung lượng DB, tăng trưởng dữ liệu.
  - Kiểm tra log lỗi hệ thống (API, ETL) để phát hiện pattern bất thường.
- **Rà soát các job định kỳ**:
  - Đảm bảo các job tính KPI nâng cao (RFM, ABC, phân tích khách) chạy đúng lịch.

## 5. Nhiệm vụ hằng tháng (Monthly)
 
- **Đối chiếu số liệu tổng với kế toán**:
  - So sánh doanh thu tháng theo data mart vs báo cáo tài chính/kế toán.
  - So sánh tồn kho tổng vs báo cáo kiểm kê/kế toán.
  - Nếu chênh lệch > ngưỡng cho phép → mở incident mức L2/L3 để điều tra.
- **Rà soát phân quyền & bảo mật**:
  - Kiểm tra danh sách user có quyền truy cập hệ thống & dashboard.
  - Hủy/điều chỉnh quyền với nhân sự đã nghỉ/đổi vị trí.
- **Review các sự cố trong tháng**:
  - Tổng hợp danh sách incident theo tuần (xem `502_incident_and_support_process.md`).
  - Chốt các action cải tiến hệ thống/quy trình để giảm lặp lại.

## 6. Ma trận trách nhiệm (RACI tóm tắt)
 
| Hoạt động | COO | Head Ops & Supply | Finance Lead | Data/IT | CHT/Store |
|----------|-----|-------------------|--------------|--------|-----------|
| Kiểm tra dashboard daily | A/R | C | C | I | I |
| Kiểm tra job ETL daily | I | I | I | A/R | - |
| Review KPI weekly | A | R | C | C | C |
| Đối chiếu số liệu với kế toán | C | C | A/R | C | - |
| Rà soát phân quyền user | A | C | C | R | - |
 
(A: Accountable, R: Responsible, C: Consulted, I: Informed)
