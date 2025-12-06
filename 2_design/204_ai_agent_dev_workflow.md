# 204. AI Agent & Quy trình phát triển hệ thống

## 1. Mục tiêu

- Định nghĩa cách sử dụng **AI Agent** trong quá trình:
  - Phân tích yêu cầu.
  - Thiết kế.
  - Viết code Python.
  - Viết test, tài liệu.

## 2. Vai trò của AI Agent

- Hỗ trợ như **junior dev + trợ lý phân tích**:
  - Sinh code mẫu (CRUD, ETL, API đơn giản).
  - Sinh test case, script migrate dữ liệu.
  - Sinh tài liệu kỹ thuật từ mô tả nghiệp vụ.

## 3. Quy trình dev đề xuất (high-level)

1. COO/Product Owner mô tả yêu cầu ở `1_urs`.
2. Thiết kế sơ bộ được ghi lại trong `2_design`.
3. AI Agent + dev sinh code, schema, ETL.
4. Key user kiểm thử (UAT) dựa trên SOP & KPI.
5. Cải tiến lặp, ghi nhận lại trong tài liệu.

## 4. Nguyên tắc sử dụng AI Agent

- AI không tự quyết kiến trúc hay nghiệp vụ; chỉ hiện thực hóa ý tưởng.
- Mọi thay đổi quan trọng đều phải:
  - Được COO/Product Owner duyệt.
  - Được ghi lại trong tài liệu `2_design`.

## 5. Liên kết với các thư mục khác

- `1_urs`: nguồn yêu cầu nghiệp vụ.
- `3_dev/frontend` + `3_dev/backend`: code thực thi.
- `3_dev/setup`: script cài đặt môi trường.
