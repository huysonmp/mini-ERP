# 019 - URS Module Inventory & Warehouse

## 1. Mục tiêu

- Mô tả yêu cầu nghiệp vụ cho module **Inventory & Warehouse**:
  - Quản lý tồn kho DC & shop.
  - Kiểm kê định kỳ/đột xuất, xử lý chênh lệch.
  - Điều chuyển nội bộ giữa kho–shop, shop–shop.
- Liên kết chặt với:
  - Chính sách tồn kho & phân loại SKU (ABC/XYZ) – `4_know/403_supply_chain_models_and_policies.md`.
  - Fact_Inventory_Snapshot, Dim_Product, Dim_Store – `2_design/202_data_kpi_backbone_design.md`.

## 2. Phạm vi & Giả định

- Phạm vi:
  - DC trung tâm + 15 shop.
  - Tồn vật lý theo SKU–location.
- Giả định:
  - Mã địa điểm (DC, shop) đã được chuẩn hóa.
  - Nhân viên kho hiểu quy trình nhập/xuất/kiểm kê cơ bản.

## 3. Vai trò sử dụng

- **Supply & Warehouse Lead**
  - Xem tổng quan tồn, tồn chậm/chết.
  - Phê duyệt điều chuyển lớn, xử lý chênh lệch sau kiểm kê.
- **Warehouse Staff / Store Staff**
  - Thực hiện nhập, xuất, điều chuyển, kiểm kê.
- **Head Ops & COO**
  - Xem KPI tồn kho, vòng quay, inventory accuracy.

## 4. Luồng nghiệp vụ chính

### 4.1. Nhập kho (từ NCC hoặc điều chuyển)

1. Từ PO đã được duyệt (xem module P2P), tạo phiếu nhập kho.
2. Nhân viên kho kiểm đếm & xác nhận số lượng.
3. Cập nhật tồn kho & lịch sử giao dịch.

### 4.2. Xuất kho bán hàng

- Xuất kho được trigger từ module O2C (bán lẻ) hoặc kênh online.
- Đảm bảo mapping đầy đủ để tính tồn chính xác theo SKU–store.

### 4.3. Điều chuyển nội bộ

1. Tạo yêu cầu điều chuyển (từ DC → shop hoặc shop ↔ shop).
2. Phê duyệt (nếu cần) → xuất tại kho nguồn, nhập tại kho đích.
3. Ghi nhận trạng thái: đang chuyển, đã nhận, hủy.

### 4.4. Kiểm kê & xử lý chênh lệch

1. Lập kế hoạch kiểm kê định kỳ theo shop/DC.
2. In danh sách tồn theo hệ thống, đi kiểm đếm thực tế.
3. Ghi lại số lượng thực, hệ thống tính chênh lệch.
4. Phê duyệt bút toán điều chỉnh tồn & ghi rõ lý do.

## 5. Yêu cầu chức năng (Functional Requirements)

- Màn hình tồn kho tổng quan theo SKU–store, filter đa chiều.
- Tạo phiếu nhập/xuất/điều chuyển với mã phiếu, trạng thái.
- Quy trình kiểm kê có 2 bước: nhập số liệu kiểm kê → duyệt điều chỉnh.

## 6. Yêu cầu dữ liệu & KPI

- Bảng dữ liệu chính (`003_data_model.md`):
  - inventory, inventory_transactions, transfer_orders (nếu có), branches, products.
- Fact & Dim (`2_design/202_data_kpi_backbone_design.md`):
  - Fact_Inventory_Snapshot, Dim_Product, Dim_Store, Dim_Date.
- KPI liên quan:
  - Stock-out rate SKU key.
  - Vòng quay tồn kho.
  - Inventory accuracy.
  - Tồn chậm/chết.

## 7. Yêu cầu phi chức năng

- Tính toàn vẹn dữ liệu: mọi phiếu nhập/xuất/điều chuyển/kiểm kê đều tạo log.
- Phân quyền chặt: nhân viên kho không được tự ý điều chỉnh tồn lớn nếu không có duyệt.

## 8. Liên kết tài liệu

- `4_know/403_supply_chain_models_and_policies.md`.
- `2_design/203_mini_erp_modules_design.md`.
- JD: `017.1.supply_warehouse_lead_mrs_ha.md`, `017.1.warehouse_staff.md`, `017.1.store_manager.md`.
