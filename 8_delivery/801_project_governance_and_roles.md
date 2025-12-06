# 801. Governance & vai trò dự án triển khai
 
## 1. Mục tiêu
 
- Định nghĩa **cách tổ chức dự án Mini ERP + Data**:
  - Sponsor, Product Owner, PM.
  - Tech/Data lead, key user theo mảng.
  - Ai chịu trách nhiệm quyết định khi có xung đột scope/ưu tiên.
 
## 2. Cấu trúc tổ chức dự án (high-level)
 
```
CEO (Sponsor)
    │
    └── COO (Product Owner Mini ERP + Data)
          │
          ├── Project Manager (PM)
          │     ├── Tech Lead (Backend/Data)
          │     ├── Frontend Lead (Flutter)
          │     └── Data Engineer / BI
          │
          └── Key Users
                ├── Head Ops & Supply
                ├── Supply & Warehouse Lead
                ├── Sales & HR Lead
                ├── Finance & Accounting Lead
                └── Store Managers (đại diện 1–2 cửa hàng)
```
 
- **Sponsor (CEO)**: định hướng chiến lược, phê duyệt ngân sách & mục tiêu.
- **Product Owner (COO)**: chịu trách nhiệm chính về **scope nghiệp vụ, KPI & ưu tiên**.
- **PM**: điều phối công việc, timeline, họp dự án, theo dõi risk/issue.
- **Tech Lead**: kiến trúc kỹ thuật, chất lượng code/backend/data.
- **Data/BI**: data model, ETL, dashboard.
- **Key Users**: đại diện nghiệp vụ từng mảng, tham gia UAT, góp ý thiết kế.
 
## 3. RACI cho các hoạt động chính
 
| Hoạt động | CEO (Sponsor) | COO (PO) | PM | Tech/Data Lead | Key Users | HR/Training |
|-----------|---------------|----------|----|----------------|-----------|------------|
| Xác định tầm nhìn, OKR dự án | A | R | C | I | I | I |
| Phê duyệt scope & roadmap từng phase | A | R | C | C | C | I |
| Thiết kế nghiệp vụ & URS | I | A/R | C | C | R | I |
| Thiết kế kỹ thuật (arch, data, module) | I | C | C | A/R | C | I |
| Phát triển & kiểm thử kỹ thuật | I | I | R | A/R | C | I |
| UAT & chấp nhận nghiệp vụ | I | A | C | C | R | I |
| Chuẩn bị đào tạo & tài liệu | I | R | C | I | C | A/R |
| Rollout từng cửa hàng/nhóm user | I | A/R | R | C | R | R |
| Quản lý risk/issue log | I | C | A/R | C | C | I |
 
(A: Accountable, R: Responsible, C: Consulted, I: Informed)
