# 402. Công thức KPI & Quy tắc ra quyết định

## 1. Mục tiêu

- Ghi lại **định nghĩa chuẩn & công thức** cho các KPI lõi toàn chuỗi.
- Gắn **quy tắc hành động** (nếu KPI vượt/ngưỡng mục tiêu) để dùng cho Mini ERP & dashboard.

## 2. Nhóm KPI doanh thu & lợi nhuận

- **Doanh thu thuần**
  - = Tổng giá bán - Giảm giá - Hàng trả lại.
- **Lãi gộp (Gross Profit)**
  - = Doanh thu thuần - Giá vốn hàng bán.
- **Tỷ suất lãi gộp (GM%)**
  - = Lãi gộp / Doanh thu thuần.

_(Sẽ bổ sung ngưỡng & rule cho từng KPI.)_

## 3. Nhóm KPI tồn kho & cung ứng

- **Stock-out rate (SKU key)**
  - = Số ngày SKU key bị hết hàng / Tổng số ngày theo dõi.
- **Vòng quay tồn kho**
  - = Giá vốn hàng bán trong kỳ / Tồn kho bình quân.
- **Tồn chậm / tồn chết**
  - Theo số ngày không bán hoặc lượng tồn > ngưỡng.
- **Inventory accuracy**
  - = 1 - (|Tồn thực tế - tồn sổ sách| / Tồn sổ sách).

## 4. Nhóm KPI tiền & COD

- **Lệch quỹ/cash drawer**
  - = |Tiền thực tế - số tiền theo hệ thống|.
- **Lệch COD**
  - = |COD thực nộp - COD theo hệ thống|.
- **Tỷ lệ nộp COD đúng hạn**
  - = Số đơn COD nộp đúng hạn / Tổng đơn COD.

## 5. Nhóm KPI giao vận & dịch vụ

- **On-time Delivery (OTD)**
  - = Số đơn giao đúng hoặc sớm hơn SLA / Tổng đơn.
- **First Attempt Success Rate**
  - = Số đơn giao thành công ngay lần đầu / Tổng đơn.
- **Khiếu nại/1.000 đơn**
  - = Số khiếu nại / (Tổng đơn / 1.000).

## 6. Quy tắc ra quyết định (decision rules) – khung

- Ví dụ:
  - Nếu **stock-out SKU key > X%** trong 30 ngày → cảnh báo + đề xuất tăng đặt hàng / xem lại forecast.
  - Nếu **inventory accuracy < Y%** tại shop → yêu cầu kiểm kê lại + review quy trình.

_(Phần này sẽ được refine để Mini ERP có thể sinh cảnh báo & đề xuất tự động.)_
