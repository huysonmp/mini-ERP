# 014 - URS Module O2C tại Cửa hàng (Order-to-Cash @ Store)

## 1. Mục tiêu

- Chuẩn hóa **yêu cầu nghiệp vụ** cho module O2C tại cửa hàng:
  - Bán hàng lẻ tại shop, trả hàng/đổi hàng.
  - Thu tiền, đóng ca, đối chiếu quỹ & tồn.
- Đảm bảo module O2C **gắn chặt với Data & KPI backbone**:
  - Fact_Sales, Dim_Date, Dim_Store, Dim_Product, Dim_Customer (xem `2_design/202_data_kpi_backbone_design.md`).
  - KPI xương sống: doanh thu, GM%, AOV, stock-out SKU key, inventory accuracy, OTD (khi có giao hàng).
- Làm rõ **vai trò sử dụng** và **luồng nghiệp vụ** để dev có thể thiết kế UI/API phù hợp.

## 2. Phạm vi & Giả định

- Phạm vi:
  - Bán hàng trực tiếp tại 15 cửa hàng mẹ & bé (walk-in, FB/online nhưng lấy hàng tại shop).
  - Không thay thế hoàn toàn POS hiện tại ngay lập tức; giai đoạn đầu có thể **đọc dữ liệu từ KiotViet** để phân tích & báo cáo.
  - Hỗ trợ trả hàng/đổi hàng đơn giản, quản lý chiết khấu & CTKM cơ bản.
- Giả định:
  - Mã cửa hàng, SKU, giá bán cơ bản đã được quản lý trong hệ thống hiện tại (POS/Excel) và được đồng bộ sang Mini ERP.
  - Chính sách giá/CTKM phức tạp vẫn do POS chính xử lý; Mini ERP ưu tiên **đo lường & gợi ý**.

## 3. Vai trò sử dụng

- **Store Manager (CHT)**
  - Theo dõi doanh thu/ngày, đơn hàng, stock-out.
  - Duyệt một số thao tác đặc biệt: giảm giá lớn, hủy đơn, điều chỉnh tồn.
- **Sales Staff / Thu ngân**
  - Tạo đơn bán, in bill, xử lý trả hàng/đổi hàng.
  - Ghi nhận phương thức thanh toán, khách hàng, ghi chú.
- **Head Ops & Supply / COO**
  - Xem tổng quan doanh thu, GM%, stock-out theo shop.
  - Xem log thao tác nhạy cảm (hủy đơn, chiết khấu lớn…).

## 4. Luồng nghiệp vụ chính

### 4.1. Tạo đơn bán lẻ tại cửa hàng

1. Nhân viên chọn cửa hàng (nếu dùng giao diện chung) → mặc định theo shop.
2. Nhập/scan SKU → hệ thống hiển thị tên SP, giá bán, tồn hiện tại tại shop.
3. Nhập số lượng, áp dụng chiết khấu/CTKM (nếu có quyền).
4. Gắn khách hàng (tìm qua SĐT/tên) hoặc tạo mới khách nhanh.
5. Xem tổng tiền, thông tin đơn (AOV, số dòng…), chọn phương thức thanh toán.
6. Lưu đơn → sinh `order_id`, `order_items`, cập nhật tồn kho real-time hoặc gần real-time.
7. In hóa đơn hoặc gửi link/ảnh hóa đơn cho khách.

### 4.2. Trả hàng / Đổi hàng

1. Tìm đơn cũ theo mã đơn/SĐT/ngày.
2. Chọn dòng hàng cần trả/đổi, nhập số lượng.
3. Xử lý chênh lệch tiền:
   - Nếu khách trả bớt hàng → hoàn tiền hoặc ghi nhận credit.
   - Nếu đổi sang hàng đắt hơn → thu thêm.
4. Cập nhật tồn kho và lịch sử đơn hàng (đơn trả/đổi linked với đơn gốc).

### 4.3. Đóng ca & đối chiếu quỹ

1. Cuối ca/ngày, CHT hoặc thu ngân vào màn hình **Đóng ca**:
   - Tổng doanh thu theo phương thức thanh toán (tiền mặt, chuyển khoản, ví…)
   - Tổng số đơn, AOV, số khách.
2. Nhập số tiền thực đếm được trong ngăn kéo → hệ thống tính **lệch quỹ**.
3. Ghi nhận người đóng ca, thời gian, ghi chú.
4. Sinh bản ghi phục vụ KPI lệch quỹ, kiểm soát nội bộ.

## 5. Yêu cầu chức năng (Functional Requirements)

### 5.1. Bán hàng & trả hàng

- Cho phép **tìm & chọn SKU** nhanh theo mã, tên, barcode.
- Kiểm tra tồn kho hiện tại tại shop (nếu không đủ tồn thì cảnh báo).
- Hỗ trợ các loại chiết khấu cơ bản:
  - Chiết khấu theo dòng (VND/%).
  - Chiết khấu toàn đơn (VND/%).
- Hỗ trợ **trả hàng/đổi hàng** với các ràng buộc:
  - Chỉ cho trả trong X ngày kể từ ngày mua (config).
  - Ghi rõ lý do trả hàng.

### 5.2. Quản lý khách hàng tại điểm bán

- Tìm kiếm khách hàng theo SĐT, tên.
- Tạo khách mới nhanh với thông tin tối thiểu: tên, SĐT, năm sinh con (optional).
- Ghi nhận lịch sử mua hàng để phục vụ RFM & CLV (xem `009_analytics_reports.md`).

### 5.3. Đóng ca & kiểm soát nội bộ

- Màn hình đóng ca cho từng shop:
  - Tổng doanh thu theo phương thức.
  - Tổng số đơn, AOV.
- Ghi nhận số tiền thực tế, tính **lệch quỹ**.
- Log hành động: ai đóng ca, lúc nào, ghi chú.

## 6. Yêu cầu dữ liệu & tích hợp

- Mapping với **Data Model** (`003_data_model.md`):
  - `orders`, `order_items`, `customers`, `inventory`.
- Mapping với **Data & KPI backbone** (`2_design/202_data_kpi_backbone_design.md`):
  - Fact_Sales, Dim_Date, Dim_Store, Dim_Product, Dim_Customer.
- Tích hợp POS hiện tại (KiotViet):
  - Giai đoạn 1: có thể **import dữ liệu đơn & tồn kho** từ POS vào data mart để tính KPI.
  - Giai đoạn sau: xem xét cho phép Mini ERP tạo đơn trực tiếp hoặc đồng bộ 2 chiều.

## 7. KPI & Báo cáo liên quan

- KPI backbone liên quan trực tiếp module O2C:
  - Doanh thu thuần shop/ngày.
  - GM% shop/tháng.
  - AOV.
  - Stock-out rate SKU key (do bán nhanh vượt tồn an toàn).
  - Inventory accuracy (qua kiểm kê vs tồn sổ).
- Báo cáo:
  - Báo cáo doanh thu/ngày theo shop & kênh.
  - Top sản phẩm bán chạy, sản phẩm không bán được.
  - Nhật ký đơn trả/đổi hàng.

## 8. Yêu cầu phi chức năng

- **Hiệu năng:**
  - Thao tác bán một đơn ≤ 3–5 giây trên máy cấu hình trung bình.
- **Tính sẵn sàng:**
  - Nếu kết nối mạng kém, cần cơ chế tối thiểu để không mất đơn (cache/lưu tạm) – sẽ refine theo kiến trúc.
- **Bảo mật & nhật ký:**
  - Log đầy đủ thao tác nhạy cảm: xóa/hủy đơn, giảm giá lớn, sửa tồn thủ công.

## 9. Liên kết tài liệu

- `003_data_model.md`: cấu trúc bảng orders, order_items, customers, inventory.
- `2_design/202_data_kpi_backbone_design.md`: Fact_Sales & KPI backbone.
- `2_design/203_mini_erp_modules_design.md`: bối cảnh module O2C trong toàn hệ thống.
- `1_urs/017.1.store_manager.md`, `017.1.sales_staff.md`: JD & KPI của CHT và NVBH.
