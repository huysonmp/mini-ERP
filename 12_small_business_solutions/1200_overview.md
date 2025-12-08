# Giải Pháp Mini ERP Cho Doanh Nghiệp Nhỏ

## Tổng Quan

Thư mục này chứa các giải pháp, hướng dẫn và cấu hình tối ưu dành riêng cho **doanh nghiệp nhỏ** (SME - Small and Medium Enterprises) với đặc điểm:

- **Quy mô:** 5-50 nhân viên
- **Doanh thu:** < 50 tỷ VNĐ/năm
- **Cửa hàng:** 1-5 điểm bán
- **Ngân sách IT:** Hạn chế

---

## Mục Tiêu

| Mục tiêu | Mô tả |
|----------|-------|
| **Đơn giản hóa** | Loại bỏ tính năng phức tạp không cần thiết |
| **Chi phí thấp** | Tối ưu hosting, license, vận hành |
| **Triển khai nhanh** | Go-live trong 2-4 tuần |
| **Tự vận hành** | Ít phụ thuộc IT chuyên nghiệp |
| **Mở rộng được** | Sẵn sàng scale khi business growth |

---

## Danh Sách Tài Liệu

| File | Nội dung |
|------|----------|
| `1201_simplified_features.md` | Danh sách tính năng tối giản |
| `1202_quick_start_guide.md` | Hướng dẫn triển khai nhanh |
| `1203_low_cost_infrastructure.md` | Hạ tầng chi phí thấp |
| `1204_single_store_setup.md` | Cấu hình cho 1 cửa hàng |
| `1205_owner_operated_guide.md` | Hướng dẫn cho chủ tự vận hành |
| `1206_growth_path.md` | Lộ trình mở rộng |

---

## Đặc Điểm Giải Pháp

### So sánh với bản đầy đủ

| Tính năng | Bản đầy đủ | Bản SME |
|-----------|------------|---------|
| Multi-store | ✅ Không giới hạn | ✅ 1-5 stores |
| Phân quyền | ✅ Chi tiết | ✅ Đơn giản (3 roles) |
| Báo cáo | ✅ 50+ mẫu | ✅ 10 mẫu cốt lõi |
| Tích hợp | ✅ API đầy đủ | ✅ Cơ bản (POS, Bank) |
| Hosting | ✅ Enterprise | ✅ Shared/VPS |
| Support | ✅ 24/7 | ✅ Business hours |

### Modules cốt lõi cho SME

```
┌─────────────────────────────────────────────────────────┐
│                    MINI ERP - SME                       │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐     │
│  │   BÁN HÀNG  │  │   KHO HÀNG  │  │  TÀI CHÍNH  │     │
│  │   (POS)     │  │ (Inventory) │  │  (Finance)  │     │
│  └─────────────┘  └─────────────┘  └─────────────┘     │
│                                                         │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐     │
│  │ KHÁCH HÀNG  │  │  BÁO CÁO    │  │  CÀI ĐẶT   │     │
│  │ (CRM basic) │  │ (Reports)   │  │ (Settings)  │     │
│  └─────────────┘  └─────────────┘  └─────────────┘     │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## Chi Phí Ước Tính

### Hạ tầng hàng tháng

| Hạng mục | Bản đầy đủ | Bản SME |
|----------|------------|---------|
| Server/Hosting | 2-5 triệu | 200-500K |
| Database | 1-2 triệu | 0 (SQLite/included) |
| Backup | 500K | 100K |
| SSL/Domain | 500K | 200K |
| **Tổng** | **4-8 triệu** | **500K-800K** |

### Triển khai một lần

| Hạng mục | Bản đầy đủ | Bản SME |
|----------|------------|---------|
| Setup & Config | 20-50 triệu | 5-10 triệu |
| Training | 10-20 triệu | 2-5 triệu |
| Data migration | 5-10 triệu | 1-2 triệu |
| **Tổng** | **35-80 triệu** | **8-17 triệu** |

---

## Ai Nên Dùng Bản SME?

### ✅ Phù hợp

- Cửa hàng bán lẻ nhỏ (thời trang, mỹ phẩm, điện thoại)
- Quán cafe, nhà hàng nhỏ
- Shop online mới bắt đầu
- Doanh nghiệp gia đình
- Startup giai đoạn đầu

### ❌ Không phù hợp

- Chuỗi > 5 cửa hàng
- Cần tích hợp phức tạp (ERP khác, WMS)
- Yêu cầu compliance cao (ngân hàng, y tế)
- Đội ngũ IT riêng

---

## Liên Hệ & Hỗ Trợ

- **Email:** support@mini-erp.vn
- **Hotline:** 1900-xxxx (8:00 - 17:00)
- **Documentation:** docs.mini-erp.vn/sme
