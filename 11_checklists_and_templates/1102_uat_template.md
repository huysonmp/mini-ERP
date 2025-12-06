# 1102. Template UAT (User Acceptance Test)

## 1. Mục tiêu

- Dùng để key user test & xác nhận module mới đáp ứng nghiệp vụ.

## 2. Template test case (bảng)

| Case ID | Module | Mô tả case | Bước thực hiện tóm tắt | Kết quả mong đợi | Kết quả thực tế | Pass/Fail | Tester | Priority | Ghi chú |
|---------|--------|-----------|-------------------------|------------------|------------------|-----------|--------|----------|--------|
| O2C-001 | O2C @ Store | Bán 1 đơn đơn giản cho khách lẻ | Tạo đơn với 1 SKU, thanh toán tiền mặt | Đơn tạo thành công, tồn kho giảm đúng, hiện trên dashboard |  |  |  |  |  |
| O2C-002 | O2C @ Store | Trả hàng 1 dòng trong đơn | Tìm đơn, chọn dòng trả, hoàn tiền cho khách | Đơn trả tạo thành công, tồn tăng đúng, doanh thu điều chỉnh |  |  |  |  |  |
| INV-001 | Inventory | Kiểm kê & điều chỉnh tồn | Tạo phiếu kiểm kê, nhập số thực, duyệt chênh lệch | Tồn sổ cập nhật theo kết quả kiểm kê, log chênh lệch |  |  |  |  |  |
| LM-001 | Last-mile & COD | Giao đơn COD thành công | Gán đơn cho shipper, cập nhật trạng thái delivered + COD đã thu | Đơn chuyển sang trạng thái giao thành công, COD ghi nhận đúng |  |  |  |  |  |

Key user có thể copy bảng này sang Excel/Google Sheet để điền khi UAT từng module.
