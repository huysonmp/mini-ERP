# 018 - URS Module P2P & Replenishment (Procure-to-Pay + Bổ sung hàng)

## 1. Mục tiêu

- Chuẩn hóa yêu cầu nghiệp vụ cho module **P2P & Replenishment**:
  - Lập kế hoạch nhập hàng theo nhu cầu & tồn kho.
  - Tạo, theo dõi & nhận PO (đơn mua hàng) từ NCC.
  - Hỗ trợ đề xuất đặt hàng tự động dựa trên Data & KPI backbone.
- Gắn kết chặt với:
  - Chính sách supply chain (xem `4_know/403_supply_chain_models_and_policies.md`).
  - Fact_Purchase, Fact_Inventory_Snapshot, Dim_Product, Dim_Store (`2_design/202_data_kpi_backbone_design.md`).

## 2. Phạm vi & Giả định

- Phạm vi:
  - Nhập hàng vào DC & cửa hàng từ NCC chính.
  - Quản lý vòng đời PO: tạo → duyệt → nhận hàng → đối soát.
- Giả định:
  - Danh sách NCC, SKU, giá mua cơ bản đã được quản lý.
  - Chính sách min/max tồn, lead time cơ bản đã được xác định trong supply chain policy.

## 3. Vai trò sử dụng

- **Supply & Warehouse Lead**
  - Lập kế hoạch đặt hàng, duyệt PO, theo dõi giao hàng.
- **Warehouse Staff**
  - Nhận hàng, kiểm đếm, nhập kho.
- **Finance & Accounting**
  - Đối soát hóa đơn mua hàng, chi phí, công nợ NCC.
- **Head Ops & COO**
  - Xem tổng quan KPI vòng quay tồn, DIO, on-time delivery NCC.

## 4. Luồng nghiệp vụ chính

### 4.1. Lập kế hoạch đặt hàng

1. Hệ thống tính **nhu cầu đặt hàng gợi ý** theo SKU–DC/shop:
   - Dựa trên bán kỳ trước (7/30 ngày), forecast đơn giản.
   - Dựa trên tồn hiện tại & tồn mục tiêu, lead time NCC.
2. Supply Lead review đề xuất:
   - Điều chỉnh số lượng theo kế hoạch CTKM, thông tin thị trường.
3. Chuyển thành **kế hoạch đặt hàng** theo NCC.

### 4.2. Tạo & duyệt PO

1. Từ kế hoạch, tạo PO chi tiết:
   - NCC, ngày dự kiến giao, địa điểm nhận.
   - Danh sách SKU, số lượng, giá dự kiến.
2. Duyệt PO (nếu cần cấp phê duyệt):
   - Trạng thái: draft → submitted → approved → sent to supplier.

### 4.3. Nhận hàng & nhập kho

1. Khi NCC giao hàng:
   - Warehouse Staff mở PO, đối chiếu số lượng & chất lượng.
2. Ghi nhận:
   - Số lượng nhận thực tế (có thể khác số lượng đặt).
   - Hàng lỗi, thiếu, dư.
3. Cập nhật tồn kho (DC/shop), lưu lịch sử nhận hàng.

### 4.4. Đối soát & công nợ NCC

1. NCC gửi hóa đơn mua hàng.
2. Kế toán đối chiếu:
   - Số lượng, giá, chiết khấu vs dữ liệu nhận hàng & PO.
3. Ghi nhận công nợ phải trả, phục vụ KPI Cash-to-Cash.

## 5. Yêu cầu chức năng (Functional Requirements)

- Lập kế hoạch đặt hàng theo SKU–store/DC.
- Tạo & quản lý PO với nhiều trạng thái.
- Ghi nhận nhận hàng (partial/full) và lý do chênh lệch.
- Ghi nhận chất lượng NCC (on-time, thiếu, lỗi).

## 6. Yêu cầu dữ liệu & KPI

- Bảng dữ liệu chính (xem `003_data_model.md`):
  - suppliers, purchase_orders, purchase_order_items, inventory.
- Fact & Dim (xem `2_design/202_data_kpi_backbone_design.md`):
  - Fact_Purchase, Fact_Inventory_Snapshot, Dim_Product, Dim_Store.
- KPI liên quan:
  - Inventory Turnover, DIO, Perfect Order Rate (nhận hàng), Supplier On-time Delivery %, tồn chậm/chết.

## 7. Yêu cầu phi chức năng

- Đảm bảo truy xuất lịch sử PO & nhận hàng để phục vụ audit.
- Phân quyền: chỉ Supply Lead & người được phân quyền mới được duyệt PO.

## 8. Liên kết tài liệu

- `4_know/403_supply_chain_models_and_policies.md`.
- `2_design/203_mini_erp_modules_design.md`.
- JD: `017.1.supply_warehouse_lead_mrs_ha.md`, `017.1.warehouse_staff.md`, `017.1.finance_accounting_lead_mrs_hoa.md`.
