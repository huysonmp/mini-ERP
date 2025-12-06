# 1104. Template ghi nhận sự cố
 
## 1. Mục tiêu
 
- Chuẩn hóa cách ghi nhận sự cố vận hành/hệ thống.
 
## 2. Mẫu form (bảng)
 
| Trường | Nội dung cần điền |
|--------|-------------------|
| ID sự cố | INC-YYYYMMDD-XXX |
| Thời gian phát hiện | 2025-11-28 09:32 |
| Người báo (tên, bộ phận, cửa hàng) | Nguyễn A – CHT CN01 |
| Mức độ (L1/L2/L3) | L2 |
| Mô tả sự cố | Ví dụ: Dashboard doanh thu không có dữ liệu ngày hôm qua |
| Ảnh hưởng | CHT không xem được doanh thu ngày hôm qua trước họp sáng |
| Bước xử lý tạm thời | Gửi file Excel backup, thông báo COO dùng tạm số liệu ngày T-2 |
| Nguyên nhân gốc (sau phân tích) | Job ETL lỗi do thay đổi schema từ POS, chưa cập nhật script |
| Hành động phòng ngừa | Cập nhật script ETL, thêm test tự động, thêm alert khi schema thay đổi |
| Người xử lý chính | Data/IT – Trần B |
| Thời gian đóng sự cố | 2025-11-28 11:15 |
 
Form này có thể được hiện thực dưới dạng:
 
- Bảng trong Mini ERP.  
- Google Form/Sheet.  
- Ticket trong tool (Jira/Trello/Notion) với cùng trường thông tin.
