# 202. Thiết kế Data & KPI Backbone

## 1. Mục tiêu

- Xác định **nguồn dữ liệu**, **mô hình dữ liệu** và **KPI backbone** phục vụ ra quyết định cho chuỗi.
- Là lớp trung gian giữa hệ thống hiện tại (POS, kế toán, Excel) và các module Mini ERP.
- Làm rõ **5–7 KPI xương sống** cho toàn chuỗi, là cơ sở để thiết kế module, dashboard, cảnh báo.

## 2. Nguồn dữ liệu (Data Sources)

### 2.1. POS (KiotViet)

- Bán hàng chi tiết theo:
  - Đơn hàng (order header).
  - Dòng đơn (order line) theo SKU.
  - Cửa hàng, kênh bán (offline/online), nhân viên.
- Thông tin giảm giá, CTKM áp dụng trên đơn/dòng.
- Trạng thái đơn: thành công, hủy, trả hàng.

### 2.2. Phần mềm kế toán

- Doanh thu ghi nhận kế toán (có thể khác doanh thu POS theo thời điểm).
- Giá vốn, chi phí vận hành, chi phí marketing.
- Công nợ phải thu/phải trả, dòng tiền vào/ra.

### 2.3. File Excel / Google Sheet

- Danh sách & cấu hình **CTKM** (không có trong POS hoặc chi tiết hơn POS).
- **Kế hoạch bán hàng** theo tháng/quý theo shop/SKU nhóm.
- **Kế hoạch nhập hàng** theo NCC, nhóm SKU.

> Ghi chú: chi tiết mapping cột → bảng trung gian/Raw layer có thể mô tả thêm sau, khi bắt đầu viết ETL.

## 3. Mô hình dữ liệu logic (Logical Data Model)

### 3.1. Fact tables (bảng sự kiện)

- **Fact_Sales** (grain: dòng đơn hàng)
  - Khóa chính: `sales_id` (hoặc composite: `order_id` + `line_no`).
  - Liên kết: `date_key`, `store_key`, `product_key`, `customer_key`, `staff_key` (nếu có Dim_Staff sau này).
  - Chỉ tiêu chính: số lượng, giá bán, giảm giá, doanh thu thuần, giá vốn (nếu gắn được), lãi gộp.

- **Fact_Inventory_Snapshot** (grain: SKU–store–ngày)
  - Khóa: `date_key`, `store_key`, `product_key`.
  - Chỉ tiêu: tồn đầu ngày, nhập trong ngày, xuất bán trong ngày, tồn cuối ngày.

- **Fact_Purchase** (grain: dòng phiếu mua hàng)
  - Khóa: `po_id`, `line_no`.
  - Chỉ tiêu: số lượng đặt, số lượng nhận, giá mua, chiết khấu, ngày đặt, ngày nhận.

- **Fact_Promo_Usage** (grain: dòng đơn–CTKM)
  - Khóa: `sales_id` + `promo_id`.
  - Chỉ tiêu: giá trị chiết khấu, loại CTKM, kênh.

- **Fact_Shipping_COD** (grain: đơn giao hàng)
  - Khóa: `shipment_id` (map từ order).
  - Chỉ tiêu: trạng thái giao (delivered, failed, returning), ngày giao, ngày thu COD, số tiền COD, phí ship.

### 3.2. Dimension tables (bảng chiều)

- **Dim_Date**
  - Ngày, tuần, tháng, quý, năm, flag cuối tuần, cuối tháng.

- **Dim_Store**
  - Mã cửa hàng, tên, khu vực, loại cửa hàng (flag key store, nhỏ/lớn), ngày mở.

- **Dim_Product (SKU)**
  - Mã SKU, tên, brand, nhóm sản phẩm (sữa, bỉm, đồ ăn dặm,…), nhóm ABC/XYZ (dùng trong supply chain), flag SKU key.

- **Dim_Customer**
  - ID khách, nhóm khách (mới, thân thiết, VIP), nguồn (online/offline), các tag cơ bản.

> Các dimension khác (Dim_Staff, Dim_Vendor, Dim_Promo) có thể bổ sung sau giai đoạn 1.

## 4. Bộ KPI backbone (5–7 KPI xương sống)

Bộ KPI chi tiết & công thức đã được mô tả ở `4_know/402_kpi_formulas_and_decision_rules.md`. 
Tài liệu này tập trung **chốt 5–7 KPI xương sống** và mapping sang Fact/Dim:

| # | KPI xương sống                                | Định nghĩa ngắn gọn                                  | Fact/Dim chính                  | Grain chuẩn          |
|---|-----------------------------------------------|------------------------------------------------------|----------------------------------|----------------------|
| 1 | Doanh thu thuần theo shop/ngày                | Doanh thu sau giảm giá & trả hàng                   | Fact_Sales, Dim_Date, Dim_Store | Store–Date          |
| 2 | Tỷ suất lãi gộp (GM%) theo shop/tháng         | Lãi gộp / Doanh thu thuần                           | Fact_Sales, Dim_Date, Dim_Store | Store–Month         |
| 3 | Stock-out rate cho SKU key                    | % ngày SKU key bị hết hàng                          | Fact_Inventory_Snapshot, Dim_Product, Dim_Store, Dim_Date | SKU–Store–Month |
| 4 | Vòng quay tồn kho theo nhóm SKU              | Giá vốn trong kỳ / Tồn kho bình quân                | Fact_Sales, Fact_Inventory_Snapshot, Dim_Product | ProductGroup–Month |
| 5 | Inventory accuracy tại shop                   | 1 - |Tồn thực tế - tồn sổ sách| / tồn sổ sách       | Fact_Inventory_Snapshot (+ kiểm kê), Dim_Store, Dim_Product | Store–Date |
| 6 | Lệch COD & tỷ lệ nộp COD đúng hạn             | Chênh lệch COD thực nộp vs hệ thống, % nộp đúng hạn | Fact_Shipping_COD, Dim_Date, Dim_Store | Store–Week/Month |
| 7 | On-time Delivery (OTD) & First Attempt Success | % đơn giao đúng SLA, % đơn thành công lần đầu       | Fact_Shipping_COD, Dim_Date, Dim_Store | Store–Week/Month |

- Các KPI chi tiết khác (khiếu nại/1.000 đơn, lệch quỹ, v.v.) sẽ được gắn thêm sau khi 7 KPI backbone vận hành ổn.
- Mỗi KPI sẽ được map về **KPI owner** và **vai trò sử dụng** thông qua file JD/KPI `1_urs/017.1.*`.

## 5. Mapping KPI ↔ Fact/Dim & vai trò sử dụng

Bảng dưới đây tóm tắt **ai dùng KPI gì, để ra quyết định gì** (chỉ phác thảo, chi tiết trong JD từng vai trò):

| KPI                              | Vai trò chính dùng                        | Quyết định chính                                           |
|----------------------------------|-------------------------------------------|------------------------------------------------------------|
| Doanh thu thuần shop/ngày        | CEO, COO, Sales & HR Lead, Store Manager | Theo dõi tăng/giảm theo shop, đánh giá CTKM, phân bổ target |
| GM% shop/tháng                   | CEO, COO, Finance Lead, Supply Lead      | Điều chỉnh mix SKU, giá bán, chính sách CTKM               |
| Stock-out rate SKU key           | Head Ops & Supply, Supply/Warehouse Lead | Tối ưu đặt hàng, phân bổ tồn giữa DC–shop                  |
| Vòng quay tồn kho                | Head Ops & Supply, Finance Lead          | Quyết định tồn mục tiêu, cắt giảm tồn chậm/chết            |
| Inventory accuracy               | Head Ops & Supply, Store/Warehouse Staff | Siết quy trình kiểm kê, nhập–xuất–điều chuyển              |
| Lệch COD & nộp COD đúng hạn      | Finance & Accounting Lead, Shipper       | Kiểm soát rủi ro tiền mặt, quy định nộp COD, đối soát      |
| OTD & First Attempt Success      | Head Ops, Shipper nội bộ, CS/Marketing   | Tối ưu tuyến giao, SLA hứa với khách, chính sách phí ship  |

## 6. Công nghệ & công cụ dữ liệu

- **DB/Data mart**: Postgres (v1) trên VPS/Cloud, thiết kế lược đồ star schema quanh Fact_Sales & Dim_*.
- **ETL**:
  - Python (pandas) + script chạy theo lịch (Windows Task Scheduler hoặc Airflow/Prefect nếu sau này phức tạp hơn).
  - Các bước chính: ingest từ POS/Excel → chuẩn hóa → load vào bảng staging → transform sang Fact/Dim.
- **BI & báo cáo**:
  - Metabase / Power BI / Looker Studio kết nối Postgres.
  - Dashboard cho CEO/COO/Lead tập trung trước vào 5–7 KPI backbone nêu trên.

## 7. Lộ trình triển khai từng bước

- **Giai đoạn 1 – Data & KPI foundation**
  - Dựng Postgres data mart tối thiểu với: Dim_Date, Dim_Store, Dim_Product, Fact_Sales.
  - Implement 3 KPI đầu tiên: doanh thu thuần, GM%, stock-out SKU key (mức đơn giản).
  - Dashboard cơ bản cho CEO/COO & Head Ops.

- **Giai đoạn 2 – Mở rộng tồn kho & COD**
  - Thêm Fact_Inventory_Snapshot, Fact_Shipping_COD.
  - Thêm KPI: vòng quay tồn, inventory accuracy, lệch COD, OTD, First Attempt.
  - Bắt đầu dùng KPI để drive quyết định đặt hàng & kiểm kê.

- **Giai đoạn 3 – Tối ưu & AI**
  - Thêm Fact_Purchase, Fact_Promo_Usage, các Dim mở rộng.
  - Xây dựng rule cảnh báo & đề xuất (dựa trên `4_know/402`): stock-out cao, tồn chết, lệch COD bất thường,…
  - Thử nghiệm mô hình dự báo bán hàng & tồn kho để đề xuất nhập hàng tự động.
