# 015 - URS Module Last-mile & COD

## 1. Mục tiêu

- Chuẩn hóa yêu cầu nghiệp vụ cho module **Last-mile & COD**:
  - Quản lý quá trình giao hàng từ cửa hàng/kho đến khách.
  - Theo dõi trạng thái giao hàng & kết quả COD.
  - Hỗ trợ kiểm soát lệch COD & KPI giao vận (OTD, First Attempt Success).
- Kết nối chặt với **Data & KPI backbone**:
  - Fact_Shipping_COD, Dim_Date, Dim_Store (xem `2_design/202_data_kpi_backbone_design.md`).
  - KPI: OTD, First Attempt Success Rate, lệch COD, tỷ lệ nộp COD đúng hạn.

## 2. Phạm vi & Giả định

- Phạm vi:
  - Đơn giao nội bộ (shipper của công ty) từ shop/DC đến khách.
  - Có thể mở rộng cho đơn giao qua đối tác (GHN, GHTK, v.v.) ở phase sau.
- Giả định:
  - Đơn hàng đã được tạo ở module O2C hoặc kênh online, có đầy đủ thông tin địa chỉ, số tiền COD.
  - Danh sách shipper nội bộ, tuyến giao (route) được quản lý trong hệ thống hoặc Excel.

## 3. Vai trò sử dụng

- **Shipper nội bộ**
  - Nhận danh sách đơn cần giao trong ngày.
  - Cập nhật trạng thái giao: đang giao, thành công, thất bại, hoàn hàng.
  - Ghi nhận số tiền COD đã thu.
- **Store Manager / Warehouse Staff**
  - Phân công đơn cho shipper.
  - In phiếu giao hàng, kiểm soát hàng xuất kho cho từng đơn.
- **Finance & Accounting Lead / Accounting Staff**
  - Đối soát COD: số tiền phải nộp vs hệ thống.
  - Theo dõi nộp COD đúng hạn.
- **Head Ops & COO**
  - Nhìn tổng quan OTD, First Attempt Success, lệch COD theo shop/shipper.

## 4. Luồng nghiệp vụ chính

### 4.1. Tạo lô giao hàng (delivery batch)

1. Chọn ngày, cửa hàng/DC, kênh (online/offline giao hàng).
2. Lọc danh sách đơn cần giao (theo trạng thái "chờ giao", khu vực, route).
3. Gán đơn cho shipper cụ thể.
4. In danh sách giao (delivery sheet) cho shipper.

### 4.2. Cập nhật trạng thái giao hàng

1. Trong ngày, shipper cập nhật trạng thái cho từng đơn:
   - Đang giao.
   - Giao thành công.
   - Thất bại (khách không nghe máy, sai địa chỉ, từ chối nhận,…).
   - Hoàn hàng (hàng quay lại shop/DC).
2. Ghi rõ **lý do thất bại** nếu không giao được.

### 4.3. Xử lý COD & đối soát

1. Với đơn COD, shipper ghi nhận **số tiền thu thực tế**.
2. Cuối ca/ngày, shipper về shop/DC: nộp tiền cho thủ quỹ/kế toán.
3. Hệ thống tính **lệch COD**:
   - Chênh lệch giữa số tiền theo hệ thống & số tiền shipper nộp.
4. Kế toán xác nhận đã nhận tiền, lưu log thời gian nộp.
5. Dữ liệu này được dùng để tính **tỷ lệ nộp COD đúng hạn** và phát hiện bất thường.

### 4.4. Xử lý đơn thất bại / hoàn hàng

1. Với đơn giao thất bại:
   - Xác định hướng xử lý: giao lại lần 2, hủy đơn, hoàn hàng về kho.
2. Cập nhật tồn kho tương ứng (hàng đã xuất kho nhưng không bán được).
3. Ghi nhận chi phí giao lại (nếu có) để phân tích hiệu quả.

## 5. Yêu cầu chức năng (Functional Requirements)

### 5.1. Quản lý danh sách đơn giao

- Lọc đơn theo:
  - Ngày tạo đơn / ngày dự kiến giao.
  - Cửa hàng/DC.
  - Khu vực giao (quận/huyện).
  - Shipper.
- Cho phép **gán nhiều đơn cho một shipper** theo tuyến.
- Cho phép in/export danh sách giao để dùng offline.

### 5.2. Cập nhật trạng thái & COD

- UI tối giản cho shipper:
  - Danh sách đơn của mình theo thứ tự tuyến.
  - Nút cập nhật trạng thái nhanh (success/fail) & chọn lý do.
- Trường dữ liệu COD:
  - Số tiền COD theo đơn.
  - Số tiền thực thu.
  - Ngày giờ thu & ngày giờ nộp.

### 5.3. Đối soát COD & kiểm soát rủi ro

- Màn hình cho kế toán xem:
  - Tổng COD phải thu theo shipper/ngày.
  - Tổng COD đã nộp & còn thiếu.
- Cảnh báo đơn COD **nộp trễ** quá X ngày.
- Lưu lịch sử đối soát cho từng shipper.

## 6. Yêu cầu dữ liệu & tích hợp

- Mapping với **Data Model** (`003_data_model.md`):
  - Các bảng giao hàng/shipper (có thể bổ sung nếu chưa có): shipments, shipment_items, shippers.
- Mapping với **Data & KPI backbone** (`2_design/202_data_kpi_backbone_design.md`):
  - Fact_Shipping_COD, Dim_Date, Dim_Store.
- Tích hợp với **kênh bán hàng hiện tại**:
  - Đơn online từ FB/Zalo/website có thể được import vào như orders với flag giao hàng.
  - Mỗi orders có thể link với một shipment record.

## 7. KPI & Báo cáo liên quan

- KPI chính:
  - **On-time Delivery (OTD)**: % đơn giao đúng hoặc sớm hơn SLA.
  - **First Attempt Success Rate**: % đơn giao thành công ngay lần đầu.
  - **Tỷ lệ nộp COD đúng hạn**.
  - **Lệch COD**: |COD thực nộp - COD theo hệ thống|.
- Báo cáo:
  - Hiệu suất shipper theo ngày/tuần/tháng.
  - Tỷ lệ giao thành công theo khu vực.
  - Danh sách đơn COD bất thường.

## 8. Yêu cầu phi chức năng

- **Tính đơn giản cho shipper**: UI phải rất dễ dùng trên mobile.
- **Độ trễ cập nhật**: khi shipper cập nhật trạng thái, thông tin nên lên hệ thống trong vòng vài phút (tùy kết nối).
- **Bảo mật & phân quyền**: shipper chỉ thấy đơn của mình; kế toán/COO thấy tổng hợp.

## 9. Liên kết tài liệu

- `003_data_model.md`: các bảng đơn hàng, khách hàng, (và bảng giao hàng/shipper nếu bổ sung).
- `2_design/202_data_kpi_backbone_design.md`: Fact_Shipping_COD & KPI giao vận.
- `2_design/203_mini_erp_modules_design.md`: bối cảnh module Last-mile & COD trong toàn hệ thống.
- `1_urs/017.1.shipper_noi_bo.md`, `017.1.store_manager.md`, `017.1.finance_accounting_lead_mrs_hoa.md`: JD & KPI vai trò liên quan.
