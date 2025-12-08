# Hướng Dẫn Triển Khai Nhanh - 2 Tuần Go-Live

## Tổng Quan Timeline

```
┌─────────────────────────────────────────────────────────────────────┐
│                    TIMELINE TRIỂN KHAI 2 TUẦN                       │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  TUẦN 1                          │  TUẦN 2                          │
│  ────────────────────────────────│──────────────────────────────── │
│  Ngày 1-2: Setup hạ tầng         │  Ngày 8-9: Training user        │
│  Ngày 3-4: Cấu hình cơ bản       │  Ngày 10-11: Test thực tế       │
│  Ngày 5-7: Nhập dữ liệu          │  Ngày 12-14: Go-live & support  │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

## TUẦN 1: CHUẨN BỊ

### Ngày 1-2: Setup Hạ Tầng

#### Checklist

- [ ] Đăng ký hosting (xem [1203_low_cost_infrastructure.md])
- [ ] Cài đặt Mini ERP
- [ ] Cấu hình domain & SSL
- [ ] Test truy cập

#### Hướng dẫn cài đặt nhanh

```bash
# 1. SSH vào server
ssh user@your-server.com

# 2. Clone source code
git clone https://github.com/mini-erp/sme-edition.git
cd sme-edition

# 3. Chạy script cài đặt tự động
chmod +x install.sh
./install.sh

# 4. Truy cập và hoàn tất setup
# https://your-domain.com/setup
```

#### Thông tin cần chuẩn bị

| Thông tin | Ví dụ |
|-----------|-------|
| Tên cửa hàng | Shop ABC |
| Địa chỉ | 123 Nguyễn Huệ, Q1, HCM |
| Số điện thoại | 0901234567 |
| Email | shop@abc.com |
| Logo | File PNG/JPG |

---

### Ngày 3-4: Cấu Hình Cơ Bản

#### Bước 1: Thông tin cửa hàng

```
Cài đặt → Thông tin cửa hàng
├── Tên cửa hàng: [____________]
├── Địa chỉ: [____________]
├── Điện thoại: [____________]
├── Email: [____________]
├── Mã số thuế: [____________]
└── Logo: [Upload]
```

#### Bước 2: Cấu hình in hóa đơn

```
Cài đặt → Mẫu in
├── Khổ giấy: [58mm / 80mm]
├── Hiện logo: [✓]
├── Hiện địa chỉ: [✓]
├── Hiện hotline: [✓]
├── Footer: [Cảm ơn quý khách!]
└── [Xem trước] [Lưu]
```

#### Bước 3: Tạo danh mục sản phẩm

Tạo danh mục đơn giản (1 cấp):

| STT | Danh mục | Ví dụ |
|-----|----------|-------|
| 1 | Danh mục 1 | Áo |
| 2 | Danh mục 2 | Quần |
| 3 | Danh mục 3 | Phụ kiện |
| 4 | Danh mục 4 | Khác |

#### Bước 4: Tạo tài khoản người dùng

```
Cài đặt → Người dùng → Thêm mới

Chủ cửa hàng:
├── Username: owner
├── Password: ********
├── Vai trò: Chủ cửa hàng
└── [Tạo]

Nhân viên:
├── Username: nhanvien01
├── Password: ********
├── Vai trò: Nhân viên
└── [Tạo]
```

---

### Ngày 5-7: Nhập Dữ Liệu

#### Cách 1: Nhập thủ công (< 100 sản phẩm)

```
Kho hàng → Sản phẩm → Thêm mới

├── Mã SP: [SP001]
├── Tên: [Áo thun nam basic]
├── Danh mục: [Áo ▼]
├── Giá nhập: [80,000]
├── Giá bán: [150,000]
├── Tồn kho: [50]
├── Mức cảnh báo: [10]
├── Barcode: [8936012345678]
└── [Lưu & Thêm tiếp]
```

#### Cách 2: Import Excel (> 100 sản phẩm)

**Bước 1:** Tải template

```
Kho hàng → Sản phẩm → Import → Tải template
```

**Bước 2:** Điền dữ liệu theo template

| Mã SP | Tên sản phẩm | Danh mục | Giá nhập | Giá bán | Tồn kho | Barcode |
|-------|--------------|----------|----------|---------|---------|---------|
| SP001 | Áo thun nam | Áo | 80000 | 150000 | 50 | 893601234 |
| SP002 | Quần jean | Quần | 150000 | 350000 | 30 | 893601235 |

**Bước 3:** Upload file

```
Kho hàng → Sản phẩm → Import → Chọn file → Upload
```

#### Nhập khách hàng (nếu có)

```
Khách hàng → Import → Tải template

| Tên | Điện thoại | Email | Địa chỉ |
|-----|------------|-------|---------|
| Nguyễn Văn A | 0901111111 | a@email.com | 123 ABC |
```

---

## TUẦN 2: ĐÀO TẠO & GO-LIVE

### Ngày 8-9: Training Người Dùng

#### Session 1: Bán hàng cơ bản (2 tiếng)

| Nội dung | Thời gian |
|----------|-----------|
| Đăng nhập hệ thống | 10 phút |
| Giao diện POS | 20 phút |
| Tìm sản phẩm | 15 phút |
| Thêm vào giỏ hàng | 15 phút |
| Thanh toán | 20 phút |
| In hóa đơn | 10 phút |
| Thực hành | 30 phút |

#### Session 2: Quản lý kho (1 tiếng)

| Nội dung | Thời gian |
|----------|-----------|
| Xem tồn kho | 10 phút |
| Nhập hàng | 20 phút |
| Kiểm kê | 15 phút |
| Thực hành | 15 phút |

#### Session 3: Báo cáo & Thu chi (1 tiếng)

| Nội dung | Thời gian |
|----------|-----------|
| Xem báo cáo doanh thu | 15 phút |
| Ghi nhận thu chi | 20 phút |
| Xem sổ quỹ | 10 phút |
| Thực hành | 15 phút |

---

### Ngày 10-11: Test Thực Tế

#### Checklist test

**Bán hàng:**
- [ ] Bán 1 sản phẩm, thanh toán tiền mặt
- [ ] Bán nhiều sản phẩm, thanh toán chuyển khoản
- [ ] Áp dụng giảm giá %
- [ ] Áp dụng giảm giá số tiền
- [ ] Trả hàng
- [ ] In hóa đơn

**Kho hàng:**
- [ ] Thêm sản phẩm mới
- [ ] Sửa thông tin sản phẩm
- [ ] Nhập hàng từ NCC
- [ ] Kiểm kê và điều chỉnh

**Tài chính:**
- [ ] Ghi nhận thu tiền
- [ ] Ghi nhận chi tiền
- [ ] Xem sổ quỹ

**Báo cáo:**
- [ ] Xem doanh thu ngày
- [ ] Xem tồn kho
- [ ] Xem công nợ

---

### Ngày 12-14: Go-Live

#### Ngày 12: Soft Launch

```
Sáng: Kiểm tra lần cuối
├── Dữ liệu đầy đủ?
├── Máy in hoạt động?
├── Internet ổn định?
└── Nhân viên sẵn sàng?

Chiều: Bán hàng thực tế
├── Bắt đầu dùng hệ thống mới
├── Support team standby
└── Ghi nhận vấn đề
```

#### Ngày 13-14: Stabilization

```
├── Xử lý vấn đề phát sinh
├── Fine-tune cấu hình
├── Training bổ sung (nếu cần)
└── Handover cho chủ cửa hàng
```

---

## Checklist Hoàn Thành

### Kỹ thuật

- [ ] Server hoạt động ổn định
- [ ] SSL certificate active
- [ ] Backup tự động được cấu hình
- [ ] Máy in kết nối OK

### Dữ liệu

- [ ] Tất cả sản phẩm đã nhập
- [ ] Tồn kho chính xác
- [ ] Khách hàng đã import (nếu có)
- [ ] Tài khoản người dùng đã tạo

### Vận hành

- [ ] Nhân viên biết cách bán hàng
- [ ] Nhân viên biết xem tồn kho
- [ ] Chủ cửa hàng biết xem báo cáo
- [ ] Có tài liệu hướng dẫn

### Hỗ trợ

- [ ] Có số hotline support
- [ ] Có group Zalo/Telegram hỗ trợ
- [ ] Có tài liệu FAQ

---

## Vấn Đề Thường Gặp & Cách Xử Lý

| Vấn đề | Nguyên nhân | Giải pháp |
|--------|-------------|-----------|
| Không đăng nhập được | Sai mật khẩu | Reset password |
| In hóa đơn lỗi | Driver máy in | Cài lại driver |
| Tồn kho sai | Nhập liệu sai | Điều chỉnh kiểm kê |
| Chậm/lag | Server yếu | Upgrade hosting |
| Mất dữ liệu | Chưa backup | Restore từ backup |

---

## Liên Hệ Hỗ Trợ

| Kênh | Thông tin | Thời gian |
|------|-----------|-----------|
| Hotline | 1900-xxxx | 8:00 - 22:00 |
| Zalo | 0901234567 | 8:00 - 22:00 |
| Email | support@mini-erp.vn | 24h response |
| Telegram | @minierp_support | 8:00 - 22:00 |
