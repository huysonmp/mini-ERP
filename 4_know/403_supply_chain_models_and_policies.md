# 403. Mô hình & chính sách chuỗi cung ứng

## 1. Mục tiêu

- Ghi lại các **mô hình, chính sách, công thức** dùng để thiết kế & vận hành chuỗi cung ứng cho chuỗi mẹ & bé.
- Là nền tảng cho các module: P2P, replenishment, tồn kho, last-mile.

## 2. Phân loại SKU (ABC/XYZ, v.v.)

- **ABC theo doanh thu/lãi gộp**:
  - A: 20% SKU tạo ~80% doanh thu/lãi.
  - B, C: các nhóm còn lại.
- **XYZ theo độ ổn định nhu cầu** (sẽ bổ sung ví dụ cụ thể).

## 3. Chính sách đặt hàng & tồn kho (replenishment)

- Reorder Point (ROP)
- Safety Stock
- Min/Max stock theo SKU–shop.

## 4. Mô hình last-mile & COD

- Giao nội bộ vs đối tác.
- Quy tắc đối soát COD.

## 5. Liên kết với thiết kế hệ thống

- Kết nối chặt với:
  - `2_design/202_data_kpi_backbone_design.md`
  - `2_design/203_mini_erp_modules_design.md`
