# Tính Năng Tối Giản Cho Doanh Nghiệp Nhỏ

## Nguyên Tắc Thiết Kế

```
┌─────────────────────────────────────────────────────────┐
│                                                         │
│   "Làm ít hơn, nhưng làm TỐT hơn"                      │
│                                                         │
│   80% giá trị từ 20% tính năng                         │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## 1. Module BÁN HÀNG (POS)

### Tính năng GIỮ LẠI

| Tính năng | Lý do giữ |
|-----------|-----------|
| Bán hàng nhanh | Core business |
| Quét barcode | Tăng tốc độ |
| Thanh toán tiền mặt/chuyển khoản | Cơ bản |
| In hóa đơn | Bắt buộc |
| Áp dụng khuyến mãi đơn giản | Cần thiết |
| Trả hàng/đổi hàng | Phổ biến |
| Xem tồn kho tại quầy | Cần thiết |

### Tính năng LOẠI BỎ

| Tính năng | Lý do loại |
|-----------|-----------|
| Multi-currency | SME chỉ dùng VNĐ |
| Split payment phức tạp | Hiếm dùng |
| Layaway/Đặt cọc phức tạp | Phức tạp hóa |
| Table management (nhà hàng) | Module riêng |
| Kitchen display | Module riêng |

### Giao diện POS đơn giản

```
┌─────────────────────────────────────────────────────────┐
│  [🔍 Tìm sản phẩm...]                    [Khách hàng ▼] │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐       │
│  │ SP 001  │ │ SP 002  │ │ SP 003  │ │ SP 004  │       │
│  │ 150,000 │ │ 200,000 │ │  85,000 │ │ 320,000 │       │
│  └─────────┘ └─────────┘ └─────────┘ └─────────┘       │
│                                                         │
│  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐       │
│  │ SP 005  │ │ SP 006  │ │ SP 007  │ │ SP 008  │       │
│  │ 450,000 │ │  95,000 │ │ 180,000 │ │ 275,000 │       │
│  └─────────┘ └─────────┘ └─────────┘ └─────────┘       │
│                                                         │
├─────────────────────────────────────────────────────────┤
│  GIỎ HÀNG                               TỔNG: 535,000  │
│  ─────────────────────────────────────────────────────  │
│  SP 001 x 2                               300,000      │
│  SP 003 x 1                                85,000      │
│  SP 007 x 1            [-] [1] [+]        180,000      │
│                        [Xóa]                           │
├─────────────────────────────────────────────────────────┤
│  Giảm giá: [______] [%/VNĐ]                            │
│  ─────────────────────────────────────────────────────  │
│  Thành tiền:                              535,000      │
│  Giảm giá:                                      0      │
│  ─────────────────────────────────────────────────────  │
│  TỔNG THANH TOÁN:                         535,000      │
├─────────────────────────────────────────────────────────┤
│  [💵 TIỀN MẶT]  [🏦 CHUYỂN KHOẢN]  [💳 THẺ]  [🔄 HỖN HỢP] │
└─────────────────────────────────────────────────────────┘
```

---

## 2. Module KHO HÀNG (Inventory)

### Tính năng GIỮ LẠI

| Tính năng | Lý do giữ |
|-----------|-----------|
| Quản lý sản phẩm | Core |
| Nhập hàng | Core |
| Kiểm kê | Bắt buộc |
| Cảnh báo hết hàng | Quan trọng |
| Xem tồn kho | Cơ bản |
| Lịch sử xuất nhập | Kiểm soát |

### Tính năng LOẠI BỎ

| Tính năng | Lý do loại |
|-----------|-----------|
| Multi-warehouse | SME thường 1 kho |
| Lot/Serial tracking | Phức tạp |
| Manufacturing/BOM | Không cần |
| Advanced forecasting | Phức tạp |
| Cross-docking | Enterprise feature |

### Cấu trúc sản phẩm đơn giản

```
Sản phẩm
├── Mã SP (auto hoặc nhập)
├── Tên sản phẩm
├── Danh mục (1 cấp)
├── Giá nhập
├── Giá bán
├── Tồn kho
├── Mức cảnh báo (min stock)
├── Barcode (optional)
└── Hình ảnh (optional)
```

---

## 3. Module TÀI CHÍNH (Finance)

### Tính năng GIỮ LẠI

| Tính năng | Lý do giữ |
|-----------|-----------|
| Thu chi cơ bản | Core |
| Sổ quỹ tiền mặt | Bắt buộc |
| Công nợ khách hàng | Quan trọng |
| Công nợ nhà cung cấp | Quan trọng |
| Báo cáo doanh thu | Cơ bản |

### Tính năng LOẠI BỎ

| Tính năng | Lý do loại |
|-----------|-----------|
| Hệ thống kế toán đầy đủ | Dùng phần mềm KT riêng |
| Multi-entity accounting | Enterprise |
| Budget planning | Phức tạp |
| Financial consolidation | Enterprise |
| Tax calculation phức tạp | Phức tạp |

### Quy trình thu chi đơn giản

```
THU TIỀN                          CHI TIỀN
─────────                         ─────────
[Khách hàng]                      [Loại chi]
[Số tiền]                         [Số tiền]
[Hình thức: TM/CK]                [Hình thức: TM/CK]
[Ghi chú]                         [Ghi chú]
[Lưu]                             [Lưu]
```

---

## 4. Module KHÁCH HÀNG (CRM Basic)

### Tính năng GIỮ LẠI

| Tính năng | Lý do giữ |
|-----------|-----------|
| Danh sách khách hàng | Core |
| Thông tin cơ bản | Cần thiết |
| Lịch sử mua hàng | Quan trọng |
| Tích điểm đơn giản | Marketing |
| Gửi SMS/Zalo | Chăm sóc |

### Tính năng LOẠI BỎ

| Tính năng | Lý do loại |
|-----------|-----------|
| Lead management | B2B feature |
| Pipeline/Funnel | B2B feature |
| Campaign automation | Phức tạp |
| Customer segmentation phức tạp | Phức tạp |
| Loyalty tiers phức tạp | Phức tạp |

### Thông tin khách hàng đơn giản

```
Khách hàng
├── Họ tên
├── Số điện thoại (key)
├── Email (optional)
├── Địa chỉ (optional)
├── Ngày sinh (optional)
├── Điểm tích lũy
├── Tổng chi tiêu
└── Ghi chú
```

---

## 5. Module BÁO CÁO (Reports)

### 10 Báo cáo cốt lõi

| # | Báo cáo | Mục đích |
|---|---------|----------|
| 1 | **Doanh thu theo ngày** | Theo dõi hàng ngày |
| 2 | **Doanh thu theo tháng** | Trend analysis |
| 3 | **Top sản phẩm bán chạy** | Quyết định nhập hàng |
| 4 | **Tồn kho hiện tại** | Quản lý stock |
| 5 | **Sản phẩm sắp hết** | Cảnh báo nhập |
| 6 | **Lợi nhuận gộp** | Đánh giá hiệu quả |
| 7 | **Công nợ phải thu** | Quản lý cash flow |
| 8 | **Công nợ phải trả** | Quản lý cash flow |
| 9 | **Thu chi trong kỳ** | Kiểm soát tài chính |
| 10 | **Khách hàng thân thiết** | Chăm sóc VIP |

### Báo cáo bị loại bỏ

- Báo cáo theo warehouse (chỉ 1 kho)
- Báo cáo nhân viên chi tiết
- Báo cáo so sánh chi nhánh
- Financial statements
- Forecast reports

---

## 6. Module CÀI ĐẶT (Settings)

### Cài đặt GIỮ LẠI

| Cài đặt | Mô tả |
|---------|-------|
| Thông tin cửa hàng | Tên, địa chỉ, logo |
| Cấu hình in | Mẫu hóa đơn |
| Người dùng | Tạo tài khoản |
| Phân quyền đơn giản | 3 roles |
| Backup data | Export/Import |

### 3 Vai trò đơn giản

```
┌─────────────────────────────────────────────────────────┐
│                    PHÂN QUYỀN                           │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  1. CHỦ CỬA HÀNG (Owner)                               │
│     └── Toàn quyền                                     │
│                                                         │
│  2. QUẢN LÝ (Manager)                                  │
│     └── Tất cả trừ: cài đặt hệ thống, xem lợi nhuận   │
│                                                         │
│  3. NHÂN VIÊN (Staff)                                  │
│     └── Chỉ: bán hàng, xem tồn kho                    │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## 7. Tính Năng KHÔNG CÓ Trong Bản SME

| Tính năng | Lý do không có | Giải pháp thay thế |
|-----------|----------------|-------------------|
| API tích hợp | Phức tạp | Export Excel |
| Multi-branch sync | Chỉ 1-2 store | Manual hoặc upgrade |
| E-commerce integration | Phức tạp | Copy paste đơn hàng |
| HR/Payroll | Scope khác | Phần mềm riêng |
| Advanced analytics | Phức tạp | Báo cáo cơ bản đủ dùng |
| Mobile app native | Chi phí cao | Web responsive |
| Offline mode | Phức tạp | Internet ổn định |

---

## Tổng Kết

### Số lượng tính năng

| Module | Bản đầy đủ | Bản SME | Giữ lại |
|--------|------------|---------|---------|
| POS | 45 | 12 | 27% |
| Inventory | 38 | 10 | 26% |
| Finance | 52 | 8 | 15% |
| CRM | 35 | 7 | 20% |
| Reports | 50 | 10 | 20% |
| Settings | 40 | 8 | 20% |
| **Tổng** | **260** | **55** | **21%** |

### Kết luận

```
Bản SME giữ lại 21% tính năng nhưng đáp ứng 80% nhu cầu
của doanh nghiệp nhỏ, với chi phí chỉ bằng 20% bản đầy đủ.
```
