# 804. Log rủi ro & vấn đề (Risk & Issue Log)

## 1. Mục tiêu

- Theo dõi các **rủi ro và vấn đề** trong quá trình triển khai.

## 2. Cấu trúc log (gợi ý)

| ID | Loại (Risk/Issue) | Mô tả | Ảnh hưởng (Impact) | Xác suất (Probability) | Mức độ (High/Med/Low) | Owner | Kế hoạch ứng phó | Trạng thái |
|----|--------------------|-------|--------------------|------------------------|------------------------|-------|------------------|-----------|
| 1 | Risk | Data từ POS thiếu/không ổn định | KPI sai, mất niềm tin vào hệ thống | Trung bình–Cao | High | COO + Head Ops | Làm rõ trách nhiệm với bên vận hành POS, thiết lập quy trình import/kiểm tra | Open |
| 2 | Risk | Thiếu thời gian của key user để UAT | Chậm tiến độ, thiết kế không sát thực tế | Trung bình | Medium | PM + COO | Lên lịch UAT rõ ràng, block thời gian, giảm scope khi cần | Open |
| 3 | Risk | Kháng cự thay đổi từ CHT/NVBH | Hệ thống không được dùng hoặc dùng lệch | Trung bình | Medium–High | COO + HR | Truyền thông rõ lợi ích, đào tạo tốt, lắng nghe feedback | Open |
| 4 | Risk | Vendor hosting/infra không ổn định | Downtime, mất dữ liệu | Thấp–Trung bình | High | PM + Tech Lead | Chọn vendor uy tín, backup định kỳ, kế hoạch DR | Open |
| 5 | Issue | Job ETL doanh thu tháng 1 lỗi, thiếu 2 shop | KPI không đúng, báo cáo sai | Đã xảy ra | High | Data/IT | Sửa script, chạy lại job, cập nhật log & postmortem | Closed |

## 3. Cách sử dụng & review

- PM là người **duy trì file log** (Excel/Notion/Google Sheet hoặc bảng trong Mini ERP).
- Mỗi tuần, trong họp dự án, review nhanh:
  - Rủi ro mới phát sinh.
  - Rủi ro cũ thay đổi mức độ.
  - Issue đã/đang/chuẩn bị được xử lý.
- Các risk/issue quan trọng liên quan vận hành lâu dài có thể được đưa sang tài liệu `7_learn_and_experiments/702_postmortem_and_retrospective.md`.
