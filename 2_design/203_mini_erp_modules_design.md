# 203. Thiết kế các module Mini ERP (O2C, P2P, COD,...)

## 1. Mục tiêu

- Liệt kê và mô tả **các module Mini ERP** sẽ phát triển quanh quy trình vận hành chính.
- Chỉ rõ: phạm vi, đối tượng dùng, input/output, liên kết với data & KPI.

## 2. Danh sách module dự kiến

1. **Module O2C tại cửa hàng (Order-to-Cash @ Store)**
   - Bán hàng, trả hàng, thu tiền, khách hàng, tồn tại shop.
2. **Module P2P & Replenishment (Procure-to-Pay + Bổ sung hàng)**
   - Đặt hàng NCC, kế hoạch nhập, đề xuất đặt hàng theo tồn & bán.
3. **Module Inventory & Warehouse**
   - Tồn kho DC/shop, kiểm kê, điều chuyển, cảnh báo tồn chậm/chết.
4. **Module Last-mile & COD**
   - Giao hàng nội bộ/đối tác, đối soát COD.
5. **Module Finance Lite**
   - Bắt cầu giữa data bán hàng – tồn – kế toán để ra báo cáo quản trị.

_(Có thể thêm/bớt module sau khi refine yêu cầu.)_

## 3. Mô tả ngắn từng module

- Mỗi module sẽ có file thiết kế chi tiết riêng (sau này):
  - Use case chính.
  - Bảng dữ liệu chính.
  - Màn hình/tương tác chính.
  - API/service liên quan.

## 4. Ưu tiên triển khai

- Phase 1: O2C @ Store + Data & KPI backbone.
- Phase 2: P2P & Replenishment + Inventory.
- Phase 3: Last-mile & COD + Finance Lite.
