# 502. Quy trình xử lý sự cố & hỗ trợ (Incident & Support)

## 1. Mục tiêu

- Định nghĩa cách tiếp nhận, phân loại, xử lý **sự cố hệ thống/data** liên quan Mini ERP.

## 2. Kênh tiếp nhận & ghi nhận sự cố

- Chọn **01 kênh chính** để tránh thất lạc thông tin (gợi ý):
  - Nhóm chat Zalo/Teams dành riêng cho "Mini ERP & Data Incident".
  - Hoặc một bảng ticket đơn giản (Excel/Notion/Jira/Trello…).
- Mọi sự cố phải **có ticket/record** với tối thiểu:
  - Thời gian phát hiện.
  - Người báo cáo, shop/bộ phận.
  - Mô tả ngắn, ảnh/chụp màn hình nếu có.
  - Mức độ nghiêm trọng ước tính (L1/L2/L3).

## 3. Phân loại mức độ (Severity Levels)

- **L1 – Minor**:
  - Lỗi nhỏ, không ảnh hưởng số đông user.
  - Ví dụ: một dashboard filter sai, lỗi giao diện ở 1 màn hình, job phân tích phụ chạy chậm.
- **L2 – Major (Partial Outage)**:
  - Ảnh hưởng một vài shop/bộ phận hoặc một nhóm chức năng.
  - Ví dụ: job ETL doanh thu ngày hôm qua lỗi; 1–2 shop không xem được dashboard chính; sai lệch KPI đáng kể cho 1 nhóm.
- **L3 – Critical (System-wide Outage / Data Corruption)**:
  - Ảnh hưởng toàn chuỗi hoặc rủi ro dữ liệu nghiêm trọng.
  - Ví dụ: Mini ERP không truy cập được; data doanh thu/tồn bị sai nghiêm trọng; job ETL ghi đè dữ liệu sai.

(SLA cho từng mức xem thêm file `503_sla_and_monitoring_metrics.md`).

## 4. Quy trình xử lý chi tiết

1. **Ghi nhận**  
  - Người phát hiện tạo ticket/tin nhắn theo mẫu: *"Thời gian – shop – mô tả – mức độ ước tính"*.
2. **Phân loại & ưu tiên**  
  - Người phụ trách trực (On-call) xác định severity (L1–L3), ưu tiên xử lý.
3. **Assign xử lý**  
  - L1: có thể để dev/IT xử lý trong giờ hành chính.
  - L2/L3: thông báo ngay cho COO/Head Ops & dev/IT để kích hoạt xử lý khẩn.
4. **Điều tra & khắc phục (Mitigation)**  
  - Xem log hệ thống/ETL, kiểm tra DB, thử tái hiện lỗi.
  - Với sự cố dữ liệu: xác định phạm vi ảnh hưởng (bảng nào, khoảng thời gian nào, shop nào).
  - Thực hiện bước giảm thiểu (ví dụ: tạm tắt 1 job, rollback view, tạm ẩn 1 KPI sai trên dashboard…).
5. **Thông báo trạng thái**  
  - Cập nhật ngắn gọn trong kênh chung: *"Đã nhận – Đang xử lý – Đã khắc phục tạm – Đã fix xong"*.
6. **Kết thúc & tổng kết (Post-incident)**  
  - Ghi lại nguyên nhân gốc (root cause) và giải pháp.
  - Đề xuất action phòng ngừa để không lặp lại (sửa code, thêm monitor, thêm check trong ETL…).

## 5. Vai trò & trách nhiệm (RACI tóm tắt)

| Hoạt động | COO | Head Ops & Supply | Finance Lead | Data/IT | CHT/Store |
|----------|-----|-------------------|--------------|--------|-----------|
| Báo cáo sự cố | I | I | I | I | R |
| Phân loại severity | C | R | C | R | I |
| Xử lý kỹ thuật | I | I | I | A/R | - |
| Quyết định tạm dừng/chuyển sang quy trình tay | A | R | C | I | C |
| Postmortem & cải tiến | A | R | C | R | I |
